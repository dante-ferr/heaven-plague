/// @description Insert description here
// You can write your code in this editor

var scale = as_width / global.cam_w
var sep = 10 * scale

//Drawing life bar
var hb_color = make_color_rgb(29, 206, 70)
var hb_w = 160 * scale
var hb_h = 16 * scale
var x1 = sep
var y1 = sep
var x2 = x1 + (obj_kael.hp * hb_w / obj_kael.max_hp) - 1
var y2 = y1 + hb_h - 1
draw_rectangle_color(x1, y1, x2, y2, hb_color, hb_color, hb_color, hb_color, false)

//Drawing mana bar
var mb_color = make_color_rgb(119, 182, 235)
var mb_w = 132 * scale
var mb_h = 9 * scale
var x1 = sep
var y1 = sep + 16 * scale
var x2 = x1 + (obj_kael.mana * mb_w / obj_kael.max_mana) - 1
var y2 = y1 + mb_h - 1
draw_rectangle_color(x1, y1, x2, y2, mb_color, mb_color, mb_color, mb_color, false)

//Drawing bars
draw_sprite_ext(spr_bars, 0, sep, sep, scale, scale, 0, c_white, 1)

//Drawing boss life bar
var bb_color = make_color_rgb(225, 131, 154)
var bb_w = sprite_get_width(spr_boss_bar) * scale
var bb_h = sprite_get_height(spr_boss_bar) * scale

var x1 = as_width - (bb_w + sep)
var y1 = sep
var x2 = x1 + (global.boss[# global.current_level, 0].hp * bb_w / global.boss[# global.current_level, 0].max_hp) - 1
var y2 = y1 + bb_h
draw_rectangle_color(x1, y1, x2, y2 - 3, bb_color, bb_color, bb_color, bb_color, false)
draw_sprite_ext(spr_boss_bar, 0, x1, y1, scale, scale, 0, c_white, 1)

//var scale = (as_width / global.cam_w)

//Drawing timers
if (surface_exists(tcs))
{
	surface_set_target(tcs)
	var tim = [obj_kael.timer_shield, obj_kael.cooldown_dash]
	var tim_max = [obj_kael.timer_shield_max, obj_kael.cooldown_dash_max]

	for (var i = 0; i < sprite_get_number(spr_timers); i ++)
	{
		//Variables
		var r = 3 * scale
	
		var xx = sep * 2
		var yy = scale * (112 + i * 55)
	
		//Drawing transparent circle
		var alp = [.25, 1]
		var max_j = [360 / (r / 2), tim[i]]
		
		draw_set_alpha(.25)
		for (var j = 0; j < 360 / (r / 2); j ++)
		{
			var len = 12 + r * scale
			var dir = 90 + (j * 360 / tim_max[i])
		
			var xx1 = xx + lengthdir_x(len, dir)
			var yy1 = yy + lengthdir_y(len, dir)
			draw_circle(xx1, yy1, r, false)
		}
		draw_set_alpha(1)
	
		//Drawing timer circle
		draw_sprite_ext(spr_timers, i, xx, yy, scale, scale, 0, c_white, 1)
	
		for (var j = 0; j < tim[i]; j ++)
		{
			var len = 12 + r * scale
			var dir = 90 + (j * 360 / tim_max[i])
		
			var xx1 = xx + lengthdir_x(len, dir)
			var yy1 = yy + lengthdir_y(len, dir)
			draw_circle(xx1, yy1, r, false)
		}
		draw_set_alpha(1)
	}
	surface_reset_target()
}
else
{
	tcs = surface_create(as_width, as_height)
}

var alpha = .75
if (surface_exists(tcs))
{
	draw_surface_ext(tcs, 0, 0, 1, 1, 0, c_white, alpha)
}