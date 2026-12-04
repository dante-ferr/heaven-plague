///@arg a_start
///@arg a_end
///@arg facing_north

function scr_animation_lenght(argument0, argument1, argument2)
{
	a_start = argument0 + (argument1 - argument0 + 1) * (facing_north * argument2)
	a_end = argument1 + (argument1 - argument0) * (facing_north * argument2)
}