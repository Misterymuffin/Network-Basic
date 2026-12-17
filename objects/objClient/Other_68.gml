show_debug_message(ds_map_keys_to_array(async_load))
var NetType = ds_map_find_value(async_load, "type")

switch NetType{
	case network_type_data:
		var buffer = ds_map_find_value(async_load, "buffer")
		
		var Data = BufferDecompose(buffer)
		
		#region HotNet
		
			if (Data.HotNet){
				switch Data.CMD{
					case ServerCMD.Hot_NetLink:
						Hot_LifeLine = [current_time, current_time]
						Hot_isConnected = true
					break
					
					case ServerCMD.Hot_UpdatePos:
						with (objPlayer){
							move_towards_point(Data.Arg1, Data.Arg2, 1)
						}
					break
					
					case ServerCMD.Hot_UpdatePlayers:
						var ExistenceCheck = false
						with (objClientDummy){
							if (self.ClientID == Data.Arg3){ExistenceCheck = true}
							if (ExistenceCheck){
								self.x = Data.Arg1	
								self.y = Data.Arg2
							}
						}
						if (!ExistenceCheck){
							var NewJoin = instance_create_depth(Data.Arg1, Data.Arg2,0, objClientDummy)	
							with (NewJoin){
								ClientID = Data.Arg3
							}
						}
					break
				}
			}
		
		#endregion
		
		#region MainNet
		
			if (!Data.HotNet){
				switch Data.CMD{
					case ServerCMD.Main_NetLinkUpdate:
						Hot_SocketID = Data.Arg1
					break
				}
			}
		
		#endregion
	break
}