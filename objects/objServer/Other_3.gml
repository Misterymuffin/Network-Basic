//scrGarbageDelete()
network_destroy(Hot_Net)
network_destroy(Main_Net)
buffer_delete(Buffer)

ds_list_destroy(SocketList)
ds_map_destroy(Hot_LifeLine)
ds_map_destroy(Hot_IPPorts)