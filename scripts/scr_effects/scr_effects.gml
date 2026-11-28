function Hit(){
	
	audio_play_sound(snd_hit_enemy,7,false);
	instance_create_layer(x+sprite_width/2,y,"Efeitos",obj_hit);
	

}

function Explosion_emeny() {
	
	instance_create_layer(x,y,"Efeitos",obj_explosion_enemy);
		
	
	
}

function Explosion_Area(){
	
	audio_play_sound(snd_explosion,7,false);

instance_destroy(other);
Hit();
instance_create_layer(x,y,"Efeitos", obj_explosion);
instance_destroy();
}