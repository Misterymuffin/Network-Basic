enum ClientCMD {
	Null = 0,
	Main_NetCheck,
	Main_ChatMSG,
	
	Hot_NetLink,
	Hot_UpdateReq,
	Hot_UpdatePos,
}
enum ServerCMD {
	Null = 0,
	Main_NetLinkUpdate,
	Main_ChatMSG,
	
	Hot_NetLink,
	Hot_UpdatePlayer,
	Hot_KillPlayer,
}

function BufferDataVerify(Data){
	var TestBuffer = buffer_create(1, buffer_grow, 1)
	buffer_seek(TestBuffer, buffer_seek_start, 0)
	buffer_write(TestBuffer, buffer_bool, Data.HotNet)
	buffer_write(TestBuffer, buffer_s16, Data.SocketID)
	buffer_write(TestBuffer, buffer_u8, Data.CMD)
	buffer_write(TestBuffer, buffer_f32, Data.Arg1)
	buffer_write(TestBuffer, buffer_f32, Data.Arg2)
	buffer_write(TestBuffer, buffer_f32, Data.Arg3)
	buffer_write(TestBuffer, buffer_string, Data.Payload)
	var CheckSum = buffer_crc32(TestBuffer, 0, buffer_tell(TestBuffer))
	buffer_delete(TestBuffer)
	show_debug_message(["Veryfying data as: ", CheckSum, Data.CheckSum])
	return CheckSum == Data.CheckSum
}

function BufferDecompose(buffer){
	
	var Decom = {}
	buffer_seek(buffer, buffer_seek_start, 0)
	struct_set(Decom, "HotNet", buffer_read(buffer, buffer_bool))
	struct_set(Decom, "SocketID", buffer_read(buffer, buffer_s16))
	struct_set(Decom, "CMD", buffer_read(buffer, buffer_u8))
	struct_set(Decom, "Arg1", buffer_read(buffer, buffer_f32))
	struct_set(Decom, "Arg2", buffer_read(buffer, buffer_f32))
	struct_set(Decom, "Arg3", buffer_read(buffer, buffer_f32))
	struct_set(Decom, "Payload", buffer_read(buffer, buffer_string))
	struct_set(Decom, "CheckSum", buffer_read(buffer, buffer_u32))
	return Decom
}

function NetWriteBuffer(Buffer, HotLine, SocketID, CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){
	buffer_seek(Buffer, buffer_seek_start, 0)
	buffer_write(Buffer, buffer_bool, HotLine)
	buffer_write(Buffer, buffer_s16, SocketID)
	buffer_write(Buffer, buffer_u8, CMD)
	buffer_write(Buffer, buffer_f32, Arg1)
	buffer_write(Buffer, buffer_f32, Arg2)
	buffer_write(Buffer, buffer_f32, Arg3)
	buffer_write(Buffer, buffer_string, Payload)
	var CheckSum = buffer_crc32(Buffer, 0, buffer_tell(Buffer))
	buffer_write(Buffer, buffer_u32, CheckSum)
}

#region Single Buffer

	#region Full
		function NetMainSendFull(Socket, CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){ //Main
			
			NetWriteBuffer(Buffer, false, -1, CMD, Arg1, Arg2, Arg3, Payload)
			var Att = network_send_packet(Socket, Buffer, buffer_tell(Buffer))
	
			if (Att>=0){ show_debug_message(["MainSend Full Success", CMD, Arg1, Arg2, Arg3, Payload])
			} else { show_debug_message(["MainSend Full Failed", CMD, Arg1, Arg2, Arg3, Payload]) }
			
			return Att>=0
		}

		function NetHotSendFull(Socket, IP, Port, CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){ //Hot
	
			NetWriteBuffer(Buffer, true, -1, CMD, Arg1, Arg2, Arg3, Payload)
			var Att = network_send_udp(Socket, IP, Port, Buffer, buffer_tell(Buffer))
	
			if (Att>=0){ show_debug_message(["HotSend Full Success", CMD, Arg1, Arg2, Arg3, Payload])
			} else { show_debug_message(["HotSend Full Failed", CMD, Arg1, Arg2, Arg3, Payload]) }
			
			return Att>=0
		}
	#endregion

	#region Basic
		function NetMainSendBasic(CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){ //Main
	
			NetWriteBuffer(Buffer, false, Main_Socket, CMD, Arg1, Arg2, Arg3, Payload)
			var Att = network_send_packet(Main_Socket, Buffer, buffer_tell(Buffer))
	
			if (Att>=0){ show_debug_message(["MainSend Basic Success", CMD, Arg1, Arg2, Arg3, Payload])
			} else { show_debug_message(["MainSend Basic Failed", CMD, Arg1, Arg2, Arg3, Payload]) }
			
			return Att>=0
	
		}

		function NetHotSendBasic(CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){ //Hot
	
			NetWriteBuffer(Buffer, true, Hot_SocketID, CMD, Arg1, Arg2, Arg3, Payload)
			var Att = network_send_udp(Hot_Socket, global.IPAddress, Hot_Port, Buffer, buffer_tell(Buffer))
	
			if (Att>=0){ show_debug_message(["HotSend Basic Success", CMD, Arg1, Arg2, Arg3, Payload])
			} else { show_debug_message(["HotSend Basic Failed", CMD, Arg1, Arg2, Arg3, Payload]) }
			
			return Att>=0
		}
	#endregion
	
	#region Specifics
		function NetMainSendFullBroadCast(CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){
			for (var i=0; i<ds_list_size(SocketList); i++){
				NetMainSendFull(ds_list_find_value(SocketList, i), CMD, Arg1, Arg2, Arg3, Payload)
			}
		}
		
		function NetHotSendFullBroadCast(CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){
			var BroadKeys = ds_map_keys_to_array(Hot_IPPorts)
			for (var i=0; i<array_length(BroadKeys); i++){
				var CurrIP = ds_map_find_value(Hot_IPPorts, BroadKeys[i]).IP
				var CurrPort = ds_map_find_value(Hot_IPPorts, BroadKeys[i]).Port
				NetHotSendFull(BroadKeys[i], CurrIP, CurrPort, CMD, Arg1, Arg2, Arg3, Payload)
			}
		}
	#endregion

#endregion
