function tip_random_amount(){
	var _tip_amount = irandom_range(1, 3);
	
	global.currency += _tip_amount;
	
	show_damage_number(_tip_amount, COIN_COLOR, obj_player);
}