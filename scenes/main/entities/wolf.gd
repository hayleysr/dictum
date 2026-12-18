class_name Wolf extends Entity

func _init():
	name = "Wolf"
	hp = 10
	vocabulary.learn_word(self, Main.pw_dictionary.slash)
