extends Node2D

var pw_dictionary = PowerWordDictionary.new()
var player = Entity.new("Godot", 20, [pw_dictionary.know])
var enemy = Entity.new("Farul", 10, [pw_dictionary.slap, pw_dictionary.slash])

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var time = str(int($TurnTimer.time_left))
	update_timer_label(time)

func update_timer_label(text) -> void:
	$Control/TimerLabel.text = text

func _on_dictionary_pressed() -> void:
	var list_visible = $Control/VerbList.visible
	$Control/VerbList.visible = !list_visible

func _on_flee_button_pressed() -> void:
	# Mostly just for dev purposes atm
	print("Battle failed (flee)")
	get_tree().change_scene_to_file("res://scenes/map/Map.tscn")

func _on_line_edit_text_submitted(new_text: String) -> void:
	# Only the player can submit words via line text
	
	var sent_word = player.vocabulary.return_word(new_text)
	if sent_word != null:
		$Control/LineEdit.clear()
		$Control/PlayerShout.text = new_text + "!"
		$ShoutTimer.start()
		sent_word.say(player, enemy)
		print("Turn ended (entered word)")
		$TurnTimer.start()
		
		# TODO: Implement turn end logic
	else:
		print("You don't know ", new_text, "!")
		

func update_match_label(new_text: String) -> void:
	$Control/MatchLabel.text = new_text

func _on_line_edit_text_changed(new_text: String) -> void:
	 #Displays a word in the player's known words above the input that most 
	 #closesly matches what the player is typing
	 #https://en.wikipedia.org/wiki/Levenshtein_distance
	 #TODO: Implement fuzzy search algorithm
	var known_word_names: Array[String]
	for word in player.vocabulary.known_words:
		known_word_names.append(word.name)
	var entries := Fuz.ListComparisons(new_text, known_word_names)
	if len(entries) != 0:
		var best_match: String = entries[0].comparedTo
		update_match_label(best_match)
	else:
		update_match_label("")

func _on_turn_timer_timeout() -> void:
	# TODO: Implement logic for determining which turn begins next
	print("Turn ended (timeout)")


func _on_shout_timer_timeout() -> void:
	$Control/PlayerShout.text = ""
