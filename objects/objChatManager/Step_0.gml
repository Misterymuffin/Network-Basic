if (keyboard_check_pressed(ord("T"))){
	ChatOn[0] = !ChatOn[0]
}

show_debug_message([ChatOn, keyboard_string])
if (ChatOn[0]){
	if (!ChatOn[1]){
		keyboard_string = ">"
		ChatOn[1] = true
	}
	if (keyboard_check_pressed(vk_enter)){
		with (objClient){
			NetMainSendBasic(ClientCMD.Main_ChatMSG, -1, -1, -1, keyboard_string)	
		}
		ChatOn = [false, 0]
	}
}
