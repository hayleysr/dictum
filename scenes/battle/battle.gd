extends Node2D

var pw_dictionary = Main.pw_dictionary
var player: Entity = Main.player
var enemy: Entity = Entity.new("Farul", "enemy", 10, [pw_dictionary.slap, pw_dictionary.slash])
# determines if the enemy or player goes first
var priority: int = randi_range(0, 1)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	match priority:
		0:
			$Control/LineEdit.editable = true
		1:
			enemy_turn()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var time = str(int($TurnTimer.time_left))
	update_timer_label(time)

func end_turn() -> void:
	if enemy.hp == 0:
		print("Victory!")
		get_tree().change_scene_to_file("res://scenes/map/Map.tscn")
	elif player.hp == 0:
		print("Defeat!")
		get_tree().change_scene_to_file("res://scenes/map/Map.tscn")
	else:
		match priority:
			0:
				# the player's turn just ended
				$TurnTimer.stop()
				update_timer_label("Enemy Turn")
				priority = 1
				$Control/LineEdit.editable = false
				enemy_turn()
			1:
				# the enemy's turn just ended
				priority = 0
				$Control/LineEdit.editable = true
				$TurnTimer.start()

func enemy_turn() -> void:
	# TODO: Potentially add an algorithm for determining which word the enemy
	# uses based on external factors, such as player hp, time of day, etc.
	# TODO: Add 5 sec timer to enemy's turn so the player can react properly
	# the word chosen by the enemy should slowly appear on screen and only be
	# said once the timer is up
	var word: Word = enemy.vocabulary.return_random_word()
	if word.word_type == "verb":
		word.say(enemy, player)
	elif word.word_type == "noun":
		word.say()
	$EnemyShout.text = word.glyph
	$EnemyShoutTimer.start()
	end_turn()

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
		$Control/PlayerShout.text = sent_word.glyph
		$PlayerShoutTimer.start()
		sent_word.say(player, enemy)
		end_turn()
	else:
		# TODO: Change to UI element
		print("You don't know ", new_text, "!")

func update_match_label(new_text: String) -> void:
	$Control/MatchLabel.text = new_text

func _on_line_edit_text_changed(new_text: String) -> void:
	var known_word_names: Array[String]
	for word in player.vocabulary.known_words:
		known_word_names.append(word.name)
	var entries := Fuz.ListComparisons(new_text, known_word_names)
	if len(entries) != 0:
		var best_match: String = entries[0].comparedTo
		var glyph: String = player.vocabulary.return_word(best_match).glyph
		update_match_label(glyph)
	else:
		update_match_label("")

func _on_turn_timer_timeout() -> void:
	# TODO: Add UI feedback
	end_turn()

func _on_player_shout_timer_timeout() -> void:
	$Control/PlayerShout.text = ""

func _on_enemy_shout_timer_timeout() -> void:
	$EnemyShout.text = ""
