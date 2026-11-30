//var confirm = keyboard_check_pressed(confirm_key);
var confirm = mouse_check_button_pressed(mb_left);
var mouse_x_pos = device_mouse_x(0);
var mouse_y_pos = device_mouse_y(0);

//Setting animations
// Animate selected option
option_selection_float = sin(current_time * option_float_speed) * option_float_height;

// Animate glow
option_glow = (sin(current_time * option_glow_speed) + 1) / 2;

//Tells how far you've gotten in reading line of text
text_progress = min(text_progress + text_speed, text_length);

//Allows for non skipping dialouge
if (input_delay > 0){
	input_delay--;
	exit;
}

//allows option movement after text is done being written
if (text_progress == text_length){
	
	////if options are present allow for movement
	//if (option_count > 0) {
	//	var up = keyboard_check_pressed(up_key);
	//	var down = keyboard_check_pressed(down_key);
		
	//	// Cycle through available options
	//	var change = down - up;
	//	if (change != 0) {
	//		current_option += change;
		
	//		// Wrap to first and last option
	//		if (current_option < 0)
	//			current_option = option_count - 1;
	//		else if (current_option >= option_count)
	//			current_option = 0;
	//	}
		
	//	// Select an option
	//	if (confirm) {
	//		var option = options[current_option];
			
	//		//Record the answer score for the interview
	//		if (instance_exists(obj_interview_controller)) {
	//			 obj_interview_controller.record_answer(option.sscore);
	//		}
			
	//		// Record the answer score for the customer
	//		if (instance_exists(obj_customer_controller)){
	//			// Record answer for score for initial question (ignore or hear out the customer)
	//			if (obj_customer_controller._init_phase_active){
	//				obj_customer_controller.record_init_answer(option.sscore);
	//			// Record answer for score for actual question
	//			} else {
	//				obj_customer_controller.record_answer(option.sscore);
	//			}
	//		}
			 
	//		options = [];
	//		option_count = 0;
			
	//		//sets the topic/ selection to which ever was pressed
	//		option.act(id);
	//	}
	//} 
	
	////Moves on to the next line of text
	//else if (confirm){
	//	next();
	//}
	
	if (option_count > 0) {
		// Find which option the mouse is hovering over
		var mouse_option = -1;
		
		for (var i = 0; i < option_count; i++) {

            var opt_x = camera_get_view_x(view_camera[0]) + option_x;
            var opt_y = camera_get_view_y(view_camera[0]) + option_y - (option_count - i - 1) * option_spacing;

            // Match the clickable area to the option's background
            if (mouse_x_pos >= opt_x &&
                mouse_x_pos <= opt_x + option_width &&
                mouse_y_pos >= opt_y - option_height / 2 &&
                mouse_y_pos <= opt_y + option_height / 2) {

                mouse_option = i;
                break;
            }
        }
		
		// Update the selcted option if hovering over it
		if (mouse_option != -1) {
            current_option = mouse_option;
        }
		
		// Select an option
		if (confirm && mouse_option != -1){
			var option = options[current_option];
			
			//Record the answer score for the interview
			if (instance_exists(obj_interview_controller)) {
				 obj_interview_controller.record_answer(option.sscore);
			}
			
			// Record the answer score for the customer
			if (instance_exists(obj_customer_controller)){
				// Record answer for score for initial question (ignore or hear out the customer)
				if (obj_customer_controller._init_phase_active){
					obj_customer_controller.record_init_answer(option.sscore);
				// Record answer for score for actual question
				} else {
					obj_customer_controller.record_answer(option.sscore);
				}
			}
			 
			options = [];
			option_count = 0;
			
			//sets the topic/ selection to which ever was pressed
			option.act(id);
		}
	}
	
	//Moves on to the next line of text
	else if (confirm){
		next();
	}
} 

////finishes typing text immediently 
//else if (confirm || keyboard_check_pressed(ord("X"))){
//	text_progress = text_length;
//}

//finishes typing text immediently 
else if (confirm || mouse_check_button_pressed(mb_right)){
	text_progress = text_length;
}
	