var TempX = 0
var TempY = 0
if (!objChatManager.ChatOn[0]){
	if (keyboard_check(vk_right)){TempX++}
	if (keyboard_check(vk_left)) {TempX--}
	if (keyboard_check(vk_down)) {TempY++}
	if (keyboard_check(vk_up))   {TempY--}
}
var Deviant = (TempX!=0 && TempY!=0)

with objClient {
	if (self.Hot_isConnected){
		NetHotSendBasic(ClientCMD.Hot_UpdatePos, TempX, TempY, Deviant)
		NetHotSendBasic(ClientCMD.Hot_UpdateReq)
	}
}