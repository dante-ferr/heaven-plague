/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Vel
vel = 1.9
velh = 0
velv = 0
dn = false

pd = 0

desli = .115

dash_vel = 10

//Atributes
max_hp = 3000
hp = max_hp

damage = 200

max_mana = 50
mana = max_mana

//Timers
timer_sh_add_max = 100
timer_sh_add = timer_sh_add_max

cooldown_dash_max = 45
cooldown_dash = cooldown_dash_max

immune = false
timer_immune_max = 70
timer_immune = timer_immune_max

timer_flash_max = 20
timer_flash = timer_flash_max

timer_attack_max = 25
timer_attack = timer_attack_max

timer_shield_max = 90
timer_shield = 0

timer_break_shield = 25

timer_stunned = 0

//States
state = "stop"
stop = .8

adversary = noone

//Target
target = false

target_rot = 0
target_rs = 3

target_x = x
target_y = y

//Sprite
shadow = spr_medium_shadow

flashAlpha = 0
flashColor = c_white