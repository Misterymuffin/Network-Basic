draw_text(5,5, "Server Status*: " + string(Main_Net >=0) + ";" + string(Hot_Net>=0))
draw_text(5,20, "Total Clients: " + string(ds_list_size(SocketList)))


for (var i=0; i<ds_list_size(SocketList); i++){
	draw_text(5, 35+(i*15), ds_list_find_value(SocketList, i))
}

var keys = ds_map_keys_to_array(Hot_LifeLine)
for (var i=0; i<array_length(keys); i++){
	draw_text(30, 35+(i*15), [keys[i], ds_map_find_value(Hot_LifeLine, keys[i])])	
}