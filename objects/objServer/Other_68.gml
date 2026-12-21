var NetType = ds_map_find_value(async_load, "type")

switch NetType{
	case network_type_connect:
		var socketConnect = ds_map_find_value(async_load, "socket")
		ds_list_add(SocketList, socketConnect)
		var NamesInUse = ""
		with (objClientDummy){
			NamesInUse += ";|>" + self.Username
		}
		
		NetMainSendFull(socketConnect, ServerCMD.Main_NetLinkUpdate, socketConnect, -1, -1, NamesInUse)
		
		var NewClient = instance_create_depth(0,0,0,objClientDummy)
		with (NewClient){
			self.ClientID = socketConnect
		}
		if (array_contains(KillQueue, socketConnect)){
			array_delete(KillQueue, array_get_index(KillQueue, socketConnect), 1)
		}
	break
	case network_type_disconnect:
		var socketDisconnect = ds_map_find_value(async_load, "socket")
		var findSocket = ds_list_find_index(SocketList, socketDisconnect)
			
		if (findSocket >= 0){
			ds_list_delete(SocketList, findSocket)
		}
		array_push(KillQueue, socketDisconnect)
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
		var DataVerify = BufferDataVerify(Data)
		
		show_debug_message("Server Received from {" + string(Data.SocketID) + "}: ")
		show_debug_message(Data)
		show_debug_message(DataVerify)
		if (!DataVerify){exit}
		
		#region HotNet
			if (Data.HotNet){
				switch Data.CMD {
					case ClientCMD.Hot_NetLink:
						//show_debug_message(["Hot NetLink From: ", Data.SocketID])
						var findLifeLine = ds_map_exists(Hot_LifeLine, Data.SocketID)
						if (findLifeLine){
							ds_map_replace(Hot_LifeLine, Data.SocketID, current_time)
							ds_map_replace(Hot_IPPorts, socket, {"IP":IP, "Port":Port, "Name": Data.Payload})
						} else {
							ds_map_add(Hot_LifeLine, Data.SocketID, current_time)
							ds_map_add(Hot_IPPorts, socket, {"IP":IP, "Port":Port, "Name": Data.Payload})
						}
						with (objClientDummy){
							if (self.ClientID == Data.SocketID){
								self.Username = Data.Payload
							}
						}
						NetHotSendFull(socket, IP, Port, ServerCMD.Hot_NetLink)
						
					break
					case ClientCMD.Hot_UpdatePos:
						var NewPos = [0,0,-1]
						with (objClientDummy){
							if (self.ClientID == Data.SocketID){
								var GotoX = Data.Arg1
								var GotoY = Data.Arg2
								if (Data.Arg3){
									GotoX = GotoX * (sqrt(2)/2)
									GotoY = GotoY * (sqrt(2)/2)
								}
								move_and_collide(GotoX, GotoY, [layer_tilemap_get_id("Collision"), objClientDummy])
								NewPos[0] = self.x
								NewPos[1] = self.y
								NewPos[2] = self.ClientID
							}
						}
						NetHotSendFull(socket, IP, Port, ServerCMD.Hot_UpdatePlayer, NewPos[0], NewPos[1], NewPos[2])
					break
					case ClientCMD.Hot_UpdateReq:
						var UpdateList = []
						with (objClientDummy){
							var Tag = [self.x, self.y, self.ClientID, Data.SocketID]
							array_push(UpdateList, [self.x, self.y, self.ClientID, self.Username])
						}
						for (var w=0; w<array_length(UpdateList); w++){
							NetHotSendFull(socket, IP, Port, ServerCMD.Hot_UpdatePlayer, UpdateList[w,0], UpdateList[w,1], UpdateList[w,2], UpdateList[w,3])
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
					
					case ClientCMD.Main_ChatMSG:
						array_push(objChatManager.Chat, Data.Payload)
						NetMainSendFullBroadCast(ServerCMD.Main_ChatMSG, -1, -1, -1, Data.Payload)
					break
				}
			}
		
		#endregion
		
	break
}