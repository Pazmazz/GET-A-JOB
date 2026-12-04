/// @desc Initialize global variables
function init_globals(){
	global.chunks_contructed = 0;
	global.can_start_game = false;
	global.round_count = 0;
	global.total_carts = 0;
	global.death_reason = "You got fired!";
	
	global.item_shop = {
		pacifier: {
			name: "Pacifier",
			price: 15,
			description: "Reduce the Boss Anger Meter by 10 points.",
			func: function(){
				global.boss_anger -= 10;
			}
		},
		
		pacifier_plus: {
			name: "Pacifier+",
			price: 25,
			description: "Reduce the Boss Anger Meter by 20 points.",
			func: function(){
				global.boss_anger -= 20;
			}
		}
	}
}