class_name Verb extends Word

var damage_value: int

func _init(new_name: String, new_glyph: String, dmg: int = 0) -> void:
	word_type = "Noun"
	name = new_name
	glyph = new_glyph
	damage_value = dmg

# TODO: Replace parameters with Player & Enemy classes
func say(origin: Entity, target: Entity) -> void:
	# origin may be used later to modify damage values
	target.take_dmg(damage_value)
