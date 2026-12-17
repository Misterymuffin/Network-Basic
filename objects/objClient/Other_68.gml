var NetType = ds_map_find_value(async_load, "type")

switch NetType{
	case network_type_data:
		var buffer = ds_map_find_value(async_load, "buffer")
		var Data = BufferDecompose(buffer)
		
		#region HotNet
		
			if (Data.HotNet){
				switch Data.CMD{
					case ServerCMD.Hot_NetLink:
						if (Hot_LifeLine != 1){
							Hot_LifeLineAverage = (Hot_LifeLineAverage + Hot_LifeLine)/2	
						}
						Hot_LifeLine = 0
						Hot_isConnected = true
					break
					case ServerCMD.Hot_UpdatePlayer: // Xpos Ypos ClientID
						var ExistenceCheck = false
						with (objClientDummy){
							if(Data.Arg3 == self.ClientID){ 
								ExistenceCheck=true
								self.x = Data.Arg1
								self.y = Data.Arg2
								self.ClientID = Data.Arg3
							}
						}
						if (!ExistenceCheck && Data.Arg3!=-1){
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
						Main_isConnected = true
						Hot_SocketID = Data.Arg1
					break
				}
					
			}
		
		#endregion
	break
}