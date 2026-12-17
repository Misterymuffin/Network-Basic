if (Hot_SocketID != -1 && Hot_LifeLine[0] == 0){NetHotSendBasic(ClientCMD.Hot_NetLink)}

Hot_LifeLine[1]++
if (Hot_LifeLine[0] + (NET_LIFELINE_BPM/NET_LIFELINE_PAD) < Hot_LifeLine[1] && Hot_SocketID != -1){
	NetHotSendBasic(ClientCMD.Hot_NetLink)
}
if (Hot_LifeLine[0] + NET_LIFELINE_BPM < Hot_LifeLine[1]){
	Hot_isConnected = false
}

Main_CheckDelay[0]++
if (Main_CheckDelay[0] == Main_CheckDelay[1]){
	Main_isConnected = NetMainSendBasic(ClientCMD.Main_NetCheck)
	Main_CheckDelay[0] = 0
}

