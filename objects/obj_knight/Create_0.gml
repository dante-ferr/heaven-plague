/// @description Insert description here
// You can write your code in this editor

event_inherited()

shadow = spr_medium_shadow

//Hp
max_hp = 5000
hp = max_hp

//Vel
start_vel = 2
gb_vel = 3
vel = start_vel
velh = 0
velv = 0

//State
state = "stop"

//Distance to Kael
dist_kael = 25
desv_dist = 80

//Sword attack
timer_sword_attack_max = 0//15
timer_sword_attack = timer_sword_attack_max

//Spin attack
spin_attack_vel = 2

timer_charge_spin_attack_max = 10
timer_charge_spin_attack = timer_charge_spin_attack_max

timer_spin_attack_max = 140
timer_spin_attack = timer_spin_attack_max

//Magic attack
create_ma = true

timer_magic_attack_max = 35
timer_magic_attack = timer_magic_attack_max

//God blessing
timer_god_blessing_max = 180
timer_god_blessing = timer_god_blessing_max

gb_aura_size = 0

has_received_gb = false

//Defense
timer_defense_max = 12
timer_defense = timer_defense_max

//Dash
dash_vel = 6

timer_dash_max = 11
timer_dash = timer_dash_max

dash_dir = noone

//Create shield attack
create_shield_attack = true

//Chance actions
wsnka = ds_grid_create(6, 2)
wsndka = ds_grid_create(6, 2)
wsska = ds_grid_create(3, 2)
wmfka = ds_grid_create(2, 2)
wdenka = ds_grid_create(2, 2)
wdefnka = ds_grid_create(6, 2)