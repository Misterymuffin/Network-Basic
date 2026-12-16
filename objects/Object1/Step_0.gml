if (keyboard_check_pressed(ord("1"))){
	
	instance_destroy(objClient)	
	instance_destroy(objServer)
	
	instance_create_depth(0,0,0,objServer)
	
} else if (keyboard_check_pressed(ord("2"))){
	
	instance_destroy(objClient)
	instance_destroy(objServer)
	
	instance_create_depth(0,0,0,objClient)
}