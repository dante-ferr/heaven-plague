/// @description Insert description here
// You can write your code in this editor

var line_c = make_color_rgb(125, 71, 95)

if (obj_shield_guy.facing_north = true) draw_self()
draw_line_width_color(x, y, obj_shield_guy.sh_hand_x, obj_shield_guy.sh_hand_y, 2, line_c, line_c)
draw_set_alpha(0.58)
draw_line_width_color(x, y + 10, obj_shield_guy.sh_hand_x, obj_shield_guy.sh_hand_y + 10, 2, line_c, line_c)
draw_set_alpha(1)
if (obj_shield_guy.facing_north = false) draw_self()