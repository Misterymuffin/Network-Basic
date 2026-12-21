if (ChatOn[0]){
	draw_text(5, window_get_height()-(window_get_height()/4), "> " + keyboard_string)
	for (var i=0; i<array_length(Chat); i++){
		draw_text(5, window_get_height()-(window_get_height()/4)-((i+1)*25), Chat[i])
	}
}
if (alarm_get(0)>0){
	for (var i=0; i<array_length(Chat); i++){
		draw_text(5, window_get_height()-(window_get_height()/4)-((i+1)*25), Chat[i])
	}
}