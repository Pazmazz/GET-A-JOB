// Ensures only one question is asked at the same time
if (instance_number(obj_customer_controller) > 1) instance_destroy();

_init_question_started = false; // Tracks if the initial question has been asked
_init_question = get_customer_init_question(_customer); // Gets the initial question to be asked
_question = get_customer_question(_customer); // Gets the main question to be asked
_question_ended = false; // // Tracks if the main question is done being asked
_init_phase_active = true; // Tracks if the initial phase is active 
_can_proceed = true; // Tracks if the phases can procreed or not

/**
 *Start the customer question by using the default initial question
 */
function start_question_asking(){
	scr_start_dialogue(_init_question);
}


/**
 * Record the score of the  answer to the initial question
 * @param {String} _score The string of the score, either "hear" or "ignore"
 */
function record_init_answer(_score){
	switch(_score) {
        case "hear": 
			_init_phase_active = false;
			_can_proceed = true;
			check_progress();
		break;

        case "ignore":
			_penalty = get_customer_ignore_penalty(_customer);
            global.boss_anger += _penalty;
			show_damage_number(_penalty, c_red, obj_player);
			global.death_reason = "You ignored too many customers!";
			log("[Game Master] Boss Anger Meter went up by +" + string(_penalty) + " becuase you ignored the customer");
			instance_destroy(_cust_inst);
			instance_destroy();
        break;
    }
}

/**
 * Record the score of the  answer to the main question
 * @param {String} _score The string of the score, either "accept" or "reject"
 */
function record_answer(_score){
	switch(_score) {
        case "accept":
			tip_random_amount();
            _can_proceed = true;
        break;

        case "reject":
			_penalty = get_customer_fail_penalty(_customer);
            global.boss_anger += _penalty;
			show_damage_number(_penalty, c_red, obj_player);
			global.death_reason = "Stupid employee, you made us look bad!";
			log("[Game Master] Boss Anger Meter went up by +" + string(_penalty) + " becuase you answered the question wrong");
			instance_destroy(_cust_inst);
			instance_destroy();
        break;
    }
	
	_question_ended = true;
}

/**
 * Check progress to see if the player can proceed to the main question
 */
function check_progress(){
	if (_can_proceed){
		scr_start_dialogue(_question);
		_can_proceed = false;
	}
}

/**
 * Clean up function for ending the customer dialogue
 */
function finish_customer_question() {
	log("[Game Master] Dialogue ended");
	global.canMove = true;
    instance_destroy(_cust_inst);
    instance_destroy();
}