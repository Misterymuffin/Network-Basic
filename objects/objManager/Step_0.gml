if (keyboard_check(vk_alt) && keyboard_check_pressed(ord("1"))){
	
	instance_destroy(objClient)	
	instance_destroy(objServer)
	with(objClientDummy){instance_destroy()}
	
	instance_create_depth(0,0,0,objServer)
	
} else if (keyboard_check(vk_alt) && keyboard_check_pressed(ord("2"))){
	
	instance_destroy(objClient)
	instance_destroy(objServer)
	with(objClientDummy){instance_destroy()}
	
	instance_create_depth(0,0,0,objClient)
} else if (keyboard_check(vk_alt) && keyboard_check_pressed(ord("3"))){
	instance_create_depth(50,50,0,objClient)
}
