extends Control

var pw_dictionary = Main.pw_dictionary
var player: Entity = Main.player
var enemy: Entity = Main.current_enemy
var enemy_word: Word
var battle_begun: bool = false

# determines if the enemy or player goes first
var priority: int = randi_range(0, 1)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$PlayerSprite.texture = player.sprite
	$EnemySprite.texture = enemy.sprite
	
	match Main.tod:
		# TODO: Replace background images with our own art
		"Dawn":
			$Background.texture = load("res://scenes/map/dawn.jpg")
		"Day":
			$Background.texture = load("res://scenes/map/day.jpg")
		"Twilight":
			$Background.texture = load("res://scenes/map/twilight.jpg")
		"Night":
			$Background.texture = load("res://scenes/map/night.jpg")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if battle_begun == false:
		update_timer_label($BeginLabel, str(int($BattleBeginTimer.time_left)))
	else:
		update_timer_label($Panel/TimerLabel ,str(int($TurnTimer.time_left)))
		if priority == 0:
			pass
		else:
			if enemy_word != null:
				update_enemy_shout(int($TurnTimer.time_left), len(enemy_word.name))

func begin_battle() -> void:
	battle_begun = true
	$BeginLabel.visible = false
	$Panel/LineEdit.editable = true
	match priority:
		0:
			update_error_label("Your turn!")
			$TurnTimer.start(10)
		1:
			update_error_label("Enemy's turn!")
			begin_enemy_turn()

func end_battle() -> void:
	get_tree().change_scene_to_file("res://scenes/map/Map.tscn")
	Main.change_tod()
	player.hp = player.max_hp

func end_turn() -> void:
	if enemy.hp == 0:
		print("Victory!")
		end_battle()
	elif player.hp == 0:
		print("Defeat")
		end_battle()
	else:
		match priority:
			0:
				# the player's turn just ended
				priority = 1
				update_error_label("Enemy's turn!")
				begin_enemy_turn()
			1:
				# the enemy's turn just ended
				$TurnTimer.start(10)
				priority = 0
				update_error_label("Your turn!")

func begin_enemy_turn() -> void:
	enemy_word = enemy.vocabulary.return_random_word()
	var word_len: int = len(enemy_word.name)
	$EnemyShout.text = enemy_word.glyph
	$EnemyShout.visible_characters = 0
	$EnemyShoutTimer.start(word_len)
	$TurnTimer.start(word_len)

func enemy_say() -> void:
	# TODO: Potentially add an algorithm for determining which word the enemy
	# uses based on external factors, such as player hp, time of day, etc.
	
	if enemy_word.word_type == "verb":
		enemy_word.say(enemy, player)
	elif enemy_word.word_type == "noun":
		enemy_word.say(enemy)

func update_enemy_shout(time_left: int, word_len: int):
	var num_char: int = word_len - time_left
	#print(num_char)
	$EnemyShout.visible_characters = num_char

func update_timer_label(label: Label, text: String) -> void:
	label.text = text

func _on_dictionary_pressed() -> void:
	var list_visible = $Panel/VerbList.visible
	$Panel/VerbList.visible = !list_visible

func _on_flee_button_pressed() -> void:
	# TODO: Add a consequence for fleeing
	end_battle()

func update_player_shout(glyph: String):
		$PlayerShout.text = glyph
		$PlayerShoutTimer.start()
		$Panel/LineEdit.clear()

func _on_line_edit_text_submitted(new_text: String) -> void:
	# Only the player can submit words via line text
	$Panel/LineEdit.clear()
	var sent_word: Word = player.vocabulary.return_word(new_text)
	if sent_word != null:
		if priority == 0:
			if sent_word.word_type != "verb":
				update_error_label("You can only say verbs on your turn!", 2)
			else:
				update_player_shout(sent_word.glyph)
				sent_word.say(player, enemy)
				end_turn()
		else:
			if sent_word.word_type != "noun":
				update_error_label("You can only say nouns on the enemy's turn!", 2)
			else:
				update_player_shout(sent_word.glyph)
				sent_word.say(player)
	else:
		var err: String = "You don't know " + new_text + "!"
		update_error_label(err)

func update_match_label(new_text: String) -> void:
	$Panel/MatchLabel.text = new_text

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
	if priority == 1:
		enemy_say()
	end_turn()

func _on_player_shout_timer_timeout() -> void:
	$PlayerShout.text = ""

func _on_enemy_shout_timer_timeout() -> void:
	$EnemyShout.text = ""

func _on_battle_begin_timer_timeout() -> void:
	begin_battle()

func update_error_label(text: String, duration: int = 1):
	$ErrorLabel.text = text
	$ErrorLabelTimer.start(duration)

func _on_error_label_timer_timeout() -> void:
	$ErrorLabel.text = ""
