if (keyboard_check_pressed(ord("T")) && !ChatOn[0]){
	ChatOn[0] = true
	keyboard_string = ""
}
if (keyboard_check_pressed(vk_escape)){
	ChatOn[0] = false
	keyboard_string = ""
}

show_debug_message([ChatOn, keyboard_string])
if (ChatOn[0]){
	if (!ChatOn[1]){
		keyboard_string = ""
		ChatOn[1] = true
	}
	if (keyboard_check_pressed(vk_enter)){
		with (objClient){
			NetMainSendBasic(ClientCMD.Main_ChatMSG, -1, -1, -1, UserName + ": " + keyboard_string)	
		}
		ChatOn = [false, 0]
		alarm[0] = CHT_HOLDUPTIME
	}
}

if (array_length(Chat) > CHT_MAXMSGAMOUNT){
	array_pop(Chat)	
}