class_name Vocabulary

# The words known by the associated entity
var known_words: Array = []

signal new_word(word: Word)
signal known_word(word: Word)

func learn_word(speaker: Entity, word: Word) -> void:
	if word in known_words:
		if speaker.type == "player":
			emit_signal("known_word", word)
	else:
		known_words.append(word)
		if speaker.type == "player":
			emit_signal("new_word", word)

func return_random_word() -> Word:
	return known_words.pick_random()

func return_word(name: String):
	for word in known_words:
		if word.name == name:
			return word
