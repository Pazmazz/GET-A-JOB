// Draw the shop box
draw_sprite_stretched(spr_menu, 0, _box_x, _box_y, _box_width, _box_height);

// Draw item prices
draw_set_colour(COIN_COLOR);

draw_text(110, 200, "15 Coins"); // Pacifier price

if (_show_description){
	draw_sprite_stretched(
		spr_menu, 
		0, 
		_description_box_x, 
		_description_box_y,
		_description_box_width,
		_description_box_height);
}