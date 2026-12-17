draw_text(5,5, "Client Status: " + string(Main_isConnected) + ";" + string(Hot_isConnected))
draw_text(5,20, "HotNet Status: " + string((Hot_LifeLineAverage-2)/NET_LIFELINE_BPM) )
show_debug_message(Hot_LifeLine)