
if(end_region) exit;


up = keyboard_check(vk_up);
down = keyboard_check(vk_down);
left = keyboard_check(vk_left);
right = keyboard_check(vk_right);

#region movimentação do personagem

if(left)
{
	hspeed = -mov_speed;
	image_index = 0;
}else if (right)
{
	hspeed = mov_speed;
	image_index = 0;
}else
{
	hspeed = 0;
	image_index = 0;
}
if(up)
{
	vspeed = -mov_speed;
	image_index = 2;
}else if (down)
{
	vspeed = mov_speed;
	image_index = 1;
}else
{
	vspeed = 0;
	image_index = 0;
}

#endregion


#region Tiros

if(keyboard_check_pressed(ord("Z")))
{
	instance_create_layer(x+sprite_width/2,y,"Efeitos",obj_flash);


	instance_create_layer(x+sprite_width/2,y,"Efeitos",obj_shoot);
	
	audio_play_sound(snd_shoot_basic,5,false);
}


if(keyboard_check(ord("Z")))
{
	shoot_explosive_timer++;
	if(shoot_explosive_timer == 30) alarm[0] = 1;
	if(shoot_explosive_timer >= shoot_explosive_duraction)
	{
		shoot_explosive_ready = true;	
	
	}
} else if(keyboard_check_released(ord("Z")))
{
	if(shoot_explosive_ready)
	{
		instance_create_layer(x+sprite_width/2,y,"Efeitos",obj_flash_2);		
		instance_create_layer(x+sprite_width/2,y,"Efeitos",obj_shoot_2);
		
		audio_play_sound(snd_shoot_special,5,false);
		
		shoot_explosive_ready = false;
		shoot_explosive_timer = 0;
	}else
	{
		shoot_explosive_timer = 0;
		
	}
	alarm[1] = 1;
}

if(particle_system_shoot !=noone){
	part_system_position(particle_system_shoot, x+sprite_width/2,y);
	
}




#endregion

if(hp_player < previous_hp and vulnerable)
{	
	audio_play_sound(snd_hit_player,7,false);
	shoot_explosive_timer = 0;
	alarm[1] = 1;
	shoot_explosive_ready = false;
	
	vulnerable = false;
	alarm[2] = 1;
	alarm[3] = 60
	previous_hp = hp_player;
		
}

if(hp_player <= 0)
{
	Explosion_emeny();
	instance_destroy();
}


if(place_meeting(x,y, obj_endRegion) and end_region == false)
{
		image_index = 0;
		
		end_region = true;
		
		hspeed = 0;
		vspeed = 0;
		alarm[4] = 120;
		alarm[5] = 240;
		
	
}

