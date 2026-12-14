class_name Noun extends Word

@export var armor_value: int

func _init(new_name: String, armor: int) -> void:
	word_type = "Verb"
	name = new_name
	armor_value = armor

func say() -> void:
	print("Adding ", armor_value, " armor!")
