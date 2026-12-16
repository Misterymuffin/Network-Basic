function scrGarbageDelete(Instance = self){
	var MultiKill = variable_instance_get_names(Instance)
	show_debug_message(MultiKill)
	for (var i=0; i<array_length(MultiKill); i++){
		show_debug_message(["MultiKill Attempt: ", MultiKill[i]])
		MultiKill[i] = [MultiKill[i], variable_instance_get(Instance, MultiKill[i])]
		if (async_load == MultiKill[i][1]){continue}
		try{ network_destroy(MultiKill[i][1]); show_debug_message("Killed Network")}
			catch (except) {show_debug_message("NoKill Network")}
		try{ buffer_delete(MultiKill[i][1]);   show_debug_message("Killed Buffer")}
			catch (except) {show_debug_message("NoKill Buffer")}
		try{ ds_list_destroy(MultiKill[i][1]); show_debug_message("Killed Ds_List")}
			catch (except) {show_debug_message("NoKill Ds_List")}
		try{ ds_map_destroy(MultiKill[i][1]);  show_debug_message("Killed Ds_Map")}
			catch (except) {show_debug_message("NoKill Ds_Map")}
		MultiKill[i] = [MultiKill[i][0], variable_instance_get(Instance, MultiKill[i][0])]
		show_debug_message(["MultiKill Final: ", MultiKill[i]])
	}
}