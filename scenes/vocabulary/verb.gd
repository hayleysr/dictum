class_name Verb extends Word

@export var damage_value: int

func _init(new_name: String, dmg: int = 0) -> void:
	word_type = "Noun"
	name = new_name
	damage_value = dmg

# TODO: Replace parameters with Player & Enemy classes
func say(origin_vocabulary: Vocabulary, target_vocabulary: Vocabulary) -> void:
	print("Dealing ", damage_value, " damage!")
