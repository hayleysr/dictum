class_name Reflect extends Verb

func _init() -> void:
	super("reflect", "𐡱𐡤𐡥𐡫𐡤𐡢𐡳")

func say(speaker: Entity, target: Entity) -> void:
	# Swaps the speaker's armor with the target's armor
	var speaker_armor: int = speaker.armor
	var target_armor: int = target.armor
	
	speaker.armor = target_armor
	target.armor = speaker_armor
	
	speaker.emit_signal("armor_changed", speaker.armor)
	target.emit_signal("armor_changed", target.armor)
