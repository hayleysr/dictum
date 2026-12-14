class_name Vocabulary extends PowerWordDictionary

# The words known by any entity
@export var known_words: Array = []

func _init(words: Array[Word] = []):
	# start with an intial vocabulary, primarily for enemies
	for word in words:
		learn_word(word)

func learn_word(word: Word) -> void:
	if word in known_words:
		print("You've already learned ", word.name)
	else:
		known_words.append(word)
		print("You've learned ", word.name)

func return_random_word() -> Word:
	return known_words.pick_random()

func return_word(name: String):
	var word_obj = null
	for word in known_words:
		if word.name == name:
			word_obj = word
	return word_obj
