if (Hot_SocketID != -1 && Hot_LifeLine == -1){NetHotSendBasic(ClientCMD.Hot_NetLink, -1, -1, -1, UserName)}

Hot_LifeLine++
if (NET_LIFELINE_BPM < Hot_LifeLine && Hot_SocketID != -1){
	NetHotSendBasic(ClientCMD.Hot_NetLink, -1, -1, -1, UserName)
	if (UserName == ""){
		UserName = "Username" + string(Hot_SocketID)
		while array_contains(BlockedNames, UserName) && UserName!=""{
			var StrLast = string_char_at(UserName, string_length(UserName))
			if (string_digits(StrLast) == StrLast){
				UserName = string_delete(UserName, string_length(UserName), 1) + string(real(StrLast)+1)
			} else {
				UserName = UserName + "1"
			}
		}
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
