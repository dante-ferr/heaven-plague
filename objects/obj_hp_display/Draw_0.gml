/// @description Insert description here
// You can write your code in this editor
var t_color

//Detecting the tipe of display
switch(display)
{
	case "damage":
		t_color = make_color_rgb(143, 69, 64)
		text = string(hp)
		break
		
	case "block":
		t_color = make_color_rgb(99, 113, 125)
		text = "Blocked!"
		//draw_sprite_part_ext(spr_bars, 0, 153, 0, 15, 15, dad.x - 18, dad.y + dsh_y - 3, dsh_xscale * 0.75, 0.75, c_white, 1)
		break
}

if (instance_exists(dad))
{
	//Drawing text
	draw_set_font(fnt_hp_display)
	draw_set_halign(fa_middle)
	draw_set_valign(fa_middle)
	draw_text_transformed_color(dad.x, dad.y + dsh_y, text, dsh_xscale, 1, 0, t_color, t_color, t_color, t_color, 1)
	draw_set_halign(fa_left)
	draw_set_valign(fa_left)
	draw_set_font(-1)

	//Uping and disappearing
	var dsh_y_max = - dad.sprite_height / 4 + 1
	
	dsh_y = lerp(dsh_y, dsh_y_max, .3)
	if (dsh_y < dsh_y_max + .01)
	{
		if (dsh_xscale > 0)
		{
			dsh_xscale -= .2
		}
		else instance_destroy()
	}
}
else instance_destroy()