class_name Noun extends Word

var armor_value: int

func _init(new_name: String, armor: int) -> void:
	word_type = "Verb"
	name = new_name
	armor_value = armor

func say(target: Entity) -> void:
	# Generally, nouns will only target the speaker, but there could be exceptions
	target.add_armor(armor_value)
