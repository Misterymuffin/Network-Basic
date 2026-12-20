draw_text(window_get_width()/2,5, "Client Status: " + string(Main_isConnected) + ";" + string(Hot_isConnected))
draw_text(window_get_width()/2,20, "HotNet Status: " + string((Hot_LifeLineAverage-2)/NET_LIFELINE_BPM))
show_debug_message(Hot_LifeLine)