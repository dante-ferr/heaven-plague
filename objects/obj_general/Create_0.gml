/// @description Insert description here
// You can write your code in this editor

//Cam
cam = view_camera[0]
global.cam_x = camera_get_view_x(cam)
global.cam_y = camera_get_view_y(cam)
global.cam_w = camera_get_view_width(cam)
global.cam_h = camera_get_view_height(cam)

//Surface recize
as_width = surface_get_width(application_surface)
as_height = surface_get_height(application_surface)
//surface_resize(application_surface, cam_w, cam_h)

//Timer circle surface
tcs = -1

//Bosses
global.boss = ds_grid_create(6, 2)
global.current_level = 5

//Chance create leave
chance_create_leaf = 6

//Arena 1 Bosses
for (var i = 0; i < 5; i ++)
{
	global.boss[# i, 1] = "arena_1"
}
global.boss[# 5, 1] = "arena_2"

global.boss[# 0, 0] = obj_shield_guy
global.boss[# 1, 0] = obj_harold
global.boss[# 2, 0] = obj_lead_kicker
global.boss[# 3, 0] = obj_googy
global.boss[# 4, 0] = obj_knight
global.boss[# 5, 0] = obj_hazel

//Global constant values
global.item_depth = 25
global.entity_depth = 50

global.tile_size = 16

//Blocking the player's commands
global.player_blocked = false

//Room
global.room_type = ""

side = 0

//Current arena
global.current_arena = 1