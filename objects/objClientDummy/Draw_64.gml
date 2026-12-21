var Hover = 20
var prevAlign = [draw_get_halign()]
draw_set_halign(fa_center)
draw_text(x-camera_get_view_x(view_camera[camera_get_active()]), y-camera_get_view_y(view_camera[camera_get_active()])-Hover, Username)
draw_set_halign(prevAlign[0])
if (ClientID == objClient.Hot_SocketID){
	draw_sprite(sprPlayer, 0, x-camera_get_view_x(view_camera[camera_get_active()]), y-camera_get_view_y(view_camera[camera_get_active()]))	
}