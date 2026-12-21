var NetType = ds_map_find_value(async_load, "type")

switch NetType{
	case network_type_data:
		var buffer = ds_map_find_value(async_load, "buffer")
		var Data = BufferDecompose(buffer)
		show_debug_message(Data)
		var DataVerify = BufferDataVerify(Data)
		if (!DataVerify){exit}
		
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
								self.Username = Data.Payload
							}
						}
						if (!ExistenceCheck && Data.Arg3!=-1){
							var NewJoin = instance_create_depth(Data.Arg1, Data.Arg2,0, objClientDummy)	
							with (NewJoin){
								ClientID = Data.Arg3
								Username = Data.Payload
							}
						}
					break
					case ServerCMD.Hot_KillPlayer:
						with (objClientDummy){
							if (self.ClientID == Data.Arg1){
								instance_destroy()	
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
						BlockedNames = string_split(Data.Payload, ";|>")
						while array_contains(BlockedNames, UserName) && UserName!=""{
							var StrLast = string_char_at(UserName, string_length(UserName))
							if (string_digits(StrLast) == StrLast){
								UserName = string_delete(UserName, string_length(UserName), 1) + string(real(StrLast)+1)
							} else {
								UserName = UserName + "1"
							}
						}
					break
					case ServerCMD.Main_ChatMSG:
						array_insert(objChatManager.Chat, 0, Data.Payload)
						objChatManager.alarm[0] = CHT_HOLDUPTIME
					break
				}
					
			}
		
		#endregion
	break
}