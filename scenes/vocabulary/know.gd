class_name Know extends Verb

func _init() -> void:
	name = "know"
	glyph = "𐡪𐡭𐡮𐡶"
	
func say(player: Entity, target: Entity) -> void:
	if float(target.hp) / float(target.max_hp) < .1 or len(player.vocabulary.known_words) == 1:
		var rand_word: Word = target.vocabulary.return_random_word()
		player.vocabulary.learn_word(player, rand_word)
	else:
		print(target.name, " refuses to yield!")
