enum ClientCMD {
	Null,
	Main_NetCheck,
	
	Hot_NetLink,
	Hot_UpdateReq,
	Hot_UpdatePos,
}
enum ServerCMD {
	Null,
	Main_NetLinkUpdate,
	
	Hot_NetLink,
	Hot_UpdatePos,
	Hot_UpdatePlayer,
}


function BufferDecompose(buffer){
	
	var Decom = {}
	buffer_seek(buffer, buffer_seek_start, 0)
	struct_set(Decom, "ParityID", buffer_read(buffer, buffer_u32))
	struct_set(Decom, "HotNet", buffer_read(buffer, buffer_bool))
	struct_set(Decom, "SocketID", buffer_read(buffer, buffer_s16))
	struct_set(Decom, "CMD", buffer_read(buffer, buffer_u8))
	struct_set(Decom, "Arg1", buffer_read(buffer, buffer_f32))
	struct_set(Decom, "Arg2", buffer_read(buffer, buffer_f32))
	struct_set(Decom, "Arg3", buffer_read(buffer, buffer_f32))
	struct_set(Decom, "Payload", buffer_read(buffer, buffer_string))
	
	return Decom
}

function NetWriteBuffer(ParityID, Buffer, HotLine, SocketID, CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){
	buffer_seek(Buffer, buffer_seek_start, 0)
	buffer_write(Buffer, buffer_u32, ParityID) //Parity Null
	buffer_write(Buffer, buffer_bool, HotLine)
	buffer_write(Buffer, buffer_s16, SocketID)
	buffer_write(Buffer, buffer_u8, CMD)
	buffer_write(Buffer, buffer_f32, Arg1)
	buffer_write(Buffer, buffer_f32, Arg2)
	buffer_write(Buffer, buffer_f32, Arg3)
	buffer_write(Buffer, buffer_string, Payload)	
}

#region Single Buffer

	#region Full
		function NetMainSendFull(Socket, CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){ //Main
			
			NetWriteBuffer(0, Buffer, false, -1, CMD, Arg1, Arg2, Arg3, Payload)
			var Att = network_send_packet(Socket, Buffer, buffer_tell(Buffer))
	
			if (Att>=0){ show_debug_message(["MainSend Full Success", CMD, Arg1, Arg2, Arg3])
			} else { show_debug_message(["MainSend Full Failed", CMD, Arg1, Arg2, Arg3]) }
			
			return Att>=0
		}

		function NetHotSendFull(Socket, IP, Port, CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){ //Hot
	
			NetWriteBuffer(0, Buffer, true, -1, CMD, Arg1, Arg2, Arg3, Payload)
			var Att = network_send_udp(Socket, IP, Port, Buffer, buffer_tell(Buffer))
	
			if (Att>=0){ show_debug_message(["HotSend Full Success", CMD, Arg1, Arg2, Arg3])
			} else { show_debug_message(["HotSend Full Failed", CMD, Arg1, Arg2, Arg3]) }
			
			return Att>=0
		}
	#endregion

	#region Basic
		function NetMainSendBasic(CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){ //Main
	
			NetWriteBuffer(0, Buffer, false, Main_Socket, CMD, Arg1, Arg2, Arg3, Payload)
			var Att = network_send_packet(Main_Socket, Buffer, buffer_tell(Buffer))
	
			if (Att>=0){ show_debug_message(["MainSend Basic Success", CMD, Arg1, Arg2, Arg3])
			} else { show_debug_message(["MainSend Basic Failed", CMD, Arg1, Arg2, Arg3]) }
			
			return Att>=0
	
		}

		function NetHotSendBasic(CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){ //Hot
	
			NetWriteBuffer(0, Buffer, true, Hot_SocketID, CMD, Arg1, Arg2, Arg3, Payload)
			var Att = network_send_udp(Hot_Socket, global.IPAddress, Hot_Port, Buffer, buffer_tell(Buffer))
	
			if (Att>=0){ show_debug_message(["HotSend Basic Success", CMD, Arg1, Arg2, Arg3])
			} else { show_debug_message(["HotSend Basic Failed", CMD, Arg1, Arg2, Arg3]) }
			
			return Att>=0
		}
	#endregion

#endregion

#region Parity Buffer

	#region Full
		function NetParitySendFull(MainSocket, HotSocket, IP, Port, CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){

			NetWriteBuffer(ParityID, Buffer, true, -1, CMD, Arg1, Arg2, Arg3, Payload)
			var AttUDP = network_send_udp(HotSocket, IP, Port, Buffer, buffer_tell(Buffer))
			NetWriteBuffer(ParityID, Buffer, false, -1, CMD, Arg1, Arg2, Arg3, Payload)
			var AttTCP = network_send_packet(MainSocket, Buffer, buffer_tell(Buffer))
	
			if (AttUDP>=0){
				if (AttTCP>=0){show_debug_message(["ParitySend Full Success", CMD, Arg1, Arg2, Arg3])
				} else {show_debug_message(["ParitySend Full UDP OK", CMD, Arg1, Arg2, Arg3])}
			} else {
				if (AttTCP>=0){show_debug_message(["ParitySend Full TCP OK", CMD, Arg1, Arg2, Arg3])
				} else {show_debug_message(["ParitySend Full Failed", CMD, Arg1, Arg2, Arg3])}
			}
			return {"TCP": AttTCP, "UDP": AttUDP}
		}

	#endregion

	#region Basic
		function NetParitySendBasic(CMD, Arg1=-1, Arg2=-1, Arg3=-1, Payload=""){
			
			var ParityID = irandom_range(1000000000, 2147483647)
			
			
			NetWriteBuffer(ParityID, Buffer, true, Hot_SocketID, CMD, Arg1, Arg2, Arg3, Payload)
			var AttUDP = network_send_udp(Hot_Socket, global.IPAddress, Hot_Port, Buffer, buffer_tell(Buffer))
			NetWriteBuffer(ParityID, Buffer, false, Main_Socket, CMD, Arg1, Arg2, Arg3, Payload)
			var AttTCP = network_send_packet(Main_Socket, Buffer, buffer_tell(Buffer))
	
			if (AttUDP>=0){
				if (AttTCP>=0){show_debug_message(["ParitySend Basic Success", CMD, Arg1, Arg2, Arg3])
				} else {show_debug_message(["ParitySend Basic UDP OK", CMD, Arg1, Arg2, Arg3])}
			} else {
				if (AttTCP>=0){show_debug_message(["ParitySend Basic TCP OK", CMD, Arg1, Arg2, Arg3])
				} else {show_debug_message(["ParitySend Basic Failed", CMD, Arg1, Arg2, Arg3])}
			}
			return {"TCP": AttTCP, "UDP": AttUDP, "ParityID": ParityID}
	
		}
	#endregion

#endregion