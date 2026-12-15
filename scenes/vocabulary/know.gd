class_name Know extends Verb

func _init() -> void:
	name = "know"
	
func say(player: Entity, target: Entity) -> void:
	
	var rand_word: Word = target.vocabulary.return_random_word()
	player.vocabulary.learn_word(rand_word)
