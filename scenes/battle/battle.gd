extends Node2D

# TODO: Make dictionary accessible so that known_words can be stored there instead
var known_words = ["know"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var time = str(int($TurnTimer.time_left))
	update_timer_label(time)

func update_timer_label(text):
	$Control/TimerLabel.text = text

func _on_dictionary_pressed() -> void:
	var list_visible = $Control/VerbList.visible
	$Control/VerbList.visible = !list_visible

func _on_flee_button_pressed() -> void:
	# Mostly just for dev purposes atm
	print("Tutorial failed (flee)")
	get_tree().change_scene_to_file("res://scenes/map/Map.tscn")

func _on_line_edit_text_submitted(new_text: String) -> void:
	if new_text in known_words:
		# TODO: Add end turn and begin turn functions & respective functions for the enemy
		$Control/LineEdit.clear()
		$Control/PlayerShout.text = new_text + "!"
		$TurnTimer.start()
		# TODO: Call proper method to instantiate the effects of the respective 
		# word in the battle
		# For example, KNOW learns a random word from the enemy's vocabulary
	else:
		print("You don't know that word!")

func _on_line_edit_text_changed(new_text: String) -> void:
	# Displays a word in the player's known words above the input that most 
	# closesly matches what the player is typing
	# https://en.wikipedia.org/wiki/Levenshtein_distance
	var reg = RegEx.new()
	

func _on_turn_timer_timeout() -> void:
	# TODO: Loop the tutorial using dialogue tree (i.e. Farul calls the player 
	# stupid and starts over)
	print("Tutorial failed (timeout)")
	get_tree().change_scene_to_file("res://scenes/map/Map.tscn")
