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
				}
			}
		
		#endregion
		
		#region MainNet
		
			if (!Data.HotNet){
				switch Data.CMD{
					case ServerCMD.Main_NetLinkUpdate:
						Hot_SocketID = Data.Arg1
						Hot_isConnected = true
					break
				}
			}
		
		#endregion
	break
}