if (keyboard_check(vk_alt)){
	if (keyboard_check_pressed(ord("Q"))){
		network_destroy(Hot_Net)
	}
	if (keyboard_check_pressed(ord("W"))){
		network_destroy(Main_Net)
	}
}


var keys = ds_map_keys_to_array(Hot_LifeLine)
for (var i=0; i<array_length(keys); i++){
	if (ds_map_find_value(Hot_LifeLine, keys[i]) + (NET_LIFELINE_MAX*NET_LIFELINE_BPM) < current_time){
		ds_map_delete(Hot_LifeLine, keys[i])	
	}
}
show_debug_message(["KillQueue", KillQueue])
if (array_length(KillQueue) > 0){
	for (var k=0; k<array_length(KillQueue); k++){
		NetHotSendFullBroadCast(ServerCMD.Hot_KillPlayer, KillQueue[k])
	}
}
