var NetType = ds_map_find_value(async_load, "type")

show_debug_message(ds_map_keys_to_array(async_load))

switch NetType{
	case network_type_connect:
		var socketConnect = ds_map_find_value(async_load, "socket")
		ds_list_add(SocketList, socketConnect)
		NetMainSendFull(socketConnect, ServerCMD.Main_NetLinkUpdate, socketConnect)
		var NewClient = instance_create_depth(0,0,0,objClientDummy)
		with (NewClient){
			ClientID = socketConnect	
		}
	break
	case network_type_disconnect:
		var socketDisconnect = ds_map_find_value(async_load, "socket")
		var findSocket = ds_list_find_index(SocketList, socketDisconnect)
			
		if (findSocket >= 0){
			ds_list_delete(SocketList, findSocket)
		}
		with (objClientDummy){
			if (self.ClientID == socketDisconnect){
				instance_destroy()
			}
		}
	break
	
	
	case network_type_data:
		var buffer = ds_map_find_value(async_load, "buffer")
		var socket = ds_map_find_value(async_load, "id")
		var IP = ds_map_find_value(async_load, "ip")
		var Port = ds_map_find_value(async_load, "port")
		
		var Data = BufferDecompose(buffer)
		
		show_debug_message("Server Received from {" + string(Data.SocketID) + "}: ")
		show_debug_message(Data)
		
		#region HotNet
			if (Data.HotNet){
				switch Data.CMD {
					case ClientCMD.Hot_NetLink:
						show_debug_message(["Hot NetLink From: ", Data.SocketID])
						var findLifeLine = ds_map_exists(Hot_LifeLine, Data.SocketID)
						if (findLifeLine){
							ds_map_replace(Hot_LifeLine, Data.SocketID, current_time)
						} else {
							ds_map_add(Hot_LifeLine, Data.SocketID, current_time)	
						}
						NetHotSendFull(socket, IP, Port, ServerCMD.Hot_NetLink)
						
					break
					case ClientCMD.Hot_UpdateReq:
						var NewPos = [0,0]
						with (objClientDummy){
							if (self.ClientID == Data.SocketID){
								var GotoX = Data.Arg1
								var GotoY = Data.Arg2
								if (Data.Arg3){
									GotoX = GotoX * (sqrt(2)/2)
									GotoY = GotoY * (sqrt(2)/2)
								}
								move_and_collide(GotoX, GotoY, layer_tilemap_get_id("Collision"))
								NewPos[0] = self.x
								NewPos[1] = self.y
							}
						}
						show_debug_message(["Deviant:  ", NewPos])
						NetHotSendFull(socket, IP, Port, ServerCMD.Hot_UpdatePos, NewPos[0], NewPos[1])
						with (objClientDummy){
							if (self.ClientID == socket){continue}
							var Tempt = [x,y, ClientID]
							with(objServer){
								NetHotSendFull(socket, IP, Port, ServerCMD.Hot_UpdatePlayers, Tempt[0], Tempt[1], Tempt[2])
							}
						}
					break
				}
			}
		#endregion
		
		#region MainNet
			if (!Data.HotNet){
				switch Data.CMD {
					case ClientCMD.Null:
					break
				}
			}
		
		#endregion
	break
}