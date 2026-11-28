if(!instance_exists(obj_player)) exit;


var _count = obj_player.shoot_explosive_timer;

if (_count >= 10 and _count < 30)
{
	image_index = 1;	
}else if(_count >= 30 and _count < 60)
{
	image_index = 2;
}else if(_count >= 60 and _count < 90)
{
	image_index = 3;
}else if(_count >= 90 and _count < 120)
{
	image_index = 4;
}else if(_count >= 120)
{
	sprite_index = spr_full_energy;
}else
{
	sprite_index = spr_energybar;
	image_index = 0;	
}
