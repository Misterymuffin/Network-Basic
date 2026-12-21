if (Hot_SocketID != -1 && Hot_LifeLine == -1){NetHotSendBasic(ClientCMD.Hot_NetLink, -1, -1, -1, UserName)}

show_debug_message(ParityTicket)

Hot_LifeLine++
if (NET_LIFELINE_BPM < Hot_LifeLine && Hot_SocketID != -1){
	NetHotSendBasic(ClientCMD.Hot_NetLink, -1, -1, -1, UserName)
	if (UserName == ""){
		UserName = "Username" + string(Hot_SocketID)	
	}
}
if (NET_LIFELINE_MAX < Hot_LifeLine){
	Hot_isConnected = false
	Hot_LifeLine = -1
	Hot_LifeLineAverage = -1
}

Main_CheckDelay++
if (Main_CheckDelay == NET_TCPCHECKDELAY){
	Main_isConnected = NetMainSendBasic(ClientCMD.Main_NetCheck)
	Main_CheckDelay = 0
}

if (!Main_isConnected){
	Hot_SocketID = -1	
}
