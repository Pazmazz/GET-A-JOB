/**
*@function Gets the amount of carts that spawned on the map
*/
function get_cart_amount(){
	var cart_num = instance_number(obj_map_cart);
	return cart_num;
}

/**
*@function Gets the minimum amount of carts that need to win the round (80% of the total)
*/
function get_win_amount(){
	return floor(global.total_carts * 0.8);
}


//function create_fake_cart(cart_num){
//	var offset_y = make_negative(30 + cart_num * 50); // Make the cart visually appear in front of the player
//}

/// @desc Initialize the round count to 0
function init_round_count(){
	global.round_count = 0;
}

/**
 * Shows a number next to specified target
 * @param {real} _num The number to display
 * @param {Constant.Colour} _color Color of the number
 * @param {Asset.GMObject} _target The target of where to show the number
 */
function show_damage_number(_num, _color, _target){
	instance_create_depth(_target.x, _target.y, _target.depth-1, obj_damage_number, {color: _color, text: _num});
}

