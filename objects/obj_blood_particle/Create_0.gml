/// @description Insert description here
// You can write your code in this editor

randomize()
side = random_range(-1.65, 1.65)
grav = 2.2

var scale = random_range(1, 1.5)
image_xscale = scale
image_yscale = scale

image_angle = random(360)
rot_side = random_range(-8, 8)

my_floor = y + random_range(-5, 8)

life = 900

dis = .075

image_blend = make_color_rgb(180, 102, 97)