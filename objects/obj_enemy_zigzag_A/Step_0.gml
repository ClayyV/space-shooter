
event_inherited();

timer += 0.01;

if(timer >= 1) timer = 0;

var _pos_atual = animcurve_channel_evaluate(canal, timer);

y = ystart + _pos_atual * amplitude;

