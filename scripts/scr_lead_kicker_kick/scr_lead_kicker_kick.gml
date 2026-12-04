///@arg timer_kick_start
///@arg timer_kick_end
///@arg a_start
///@arg a_end
///@arg facing_north
///@arg timer_kick_start_frame
///@arg kick_mode
function scr_lead_kicker_kick(argument0, argument1, argument2, argument3, argument4, argument5, argument6) {

	timer_kick_start = argument0
	timer_kick_end = argument1
			
	scr_animation_lenght(argument2, argument3, argument4)
	timer_kick_start_frame = argument5
	kick_mode = argument6

	state = "kick"


}
