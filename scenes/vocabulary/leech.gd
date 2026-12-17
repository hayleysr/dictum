class_name Leech extends Verb

func _init() -> void:
	name = "leech"
	glyph = "𐡪𐡭𐡮𐡶"

func say(speaker: Entity, target: Entity) -> void:
	var rand_num: int = randi_range(1, 5)
	target.take_dmg(rand_num)
	speaker.add_hp(rand_num)
