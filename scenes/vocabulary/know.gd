class_name Know extends Verb


func _init() -> void:
	name = "know"
	
func say(player_vocab: Vocabulary, enemy_vocabulary: Vocabulary) -> void:
	var rand_word: Word = enemy_vocabulary.return_random_word()
	player_vocab.learn_word(rand_word)
	print(rand_word.name)
