class_name Vocabulary

# The words known by any entity
var known_words: Array = []

func learn_word(speaker: Entity, word: Word) -> void:
	if word in known_words:
		if speaker.type == "player":
			# TODO: Add GUI element
			print("You've already learned ", word.name)
	else:
		known_words.append(word)
		if speaker.type == "player":
			# TODO: Add GUI element
			print("You've learned ", word.name)

func return_random_word() -> Word:
	return known_words.pick_random()

func return_word(name: String):
	var word_obj = null
	for word in known_words:
		if word.name == name:
			word_obj = word
	return word_obj
