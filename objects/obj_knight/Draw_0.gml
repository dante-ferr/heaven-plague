/// @description Insert description here
// You can write your code in this editor

//Gd aura
var scale = 1.15
var col = make_color_rgb(0, 247, 245)
var alpha = .45

draw_sprite_part_ext(sprite_index, image_index, 0, 0, abs(sprite_width),
gb_aura_size, x - sprite_width / 2 * scale, y - sprite_height / 2 * scale, scale * image_xscale, scale, col, alpha)

event_inherited()