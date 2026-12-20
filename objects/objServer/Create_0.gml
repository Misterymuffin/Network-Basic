/*
Credits to:
	https://docs.google.com/document/d/1n3BBuRgSGi7a5MsoqeajcuusvlSdgTxsIwnb-_rZ_3A/edit?tab=t.0

*/

Main_NetType = network_socket_tcp;
Main_Port = 64100;
Main_Net = network_create_server(Main_NetType, Main_Port, NET_MAXCLIENTS);

Hot_NetType = network_socket_udp;
Hot_Port = 65100;
Hot_Net = network_create_server(Hot_NetType, Hot_Port, NET_MAXCLIENTS);
Hot_LifeLine = ds_map_create();
Hot_IPPorts = ds_map_create();

KillQueue = []

BuffSize = 1;
BuffType = buffer_grow;
BuffAlignment = 1;
Buffer = buffer_create(BuffSize, BuffType, BuffAlignment);

SocketList = ds_list_create();

//instance_create_depth(0,0,0, objClient)
