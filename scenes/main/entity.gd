class_name Entity

var max_hp: int
var hp: int
var armor: int = 0
var vocabulary: Vocabulary = Vocabulary.new()
var name: String
var type: String

signal hp_damaged(value: int)
signal armor_damaged(value: int)

func _init(name_value: String, type_value: String, hitpoints: int, words: Array[Word] = []) -> void:
	name = name_value
	max_hp = hitpoints
	hp = max_hp
	type = type_value
	
	for word in words:
		vocabulary.learn_word(self, word)

func take_dmg(value: int):
	var overflow: int = 0
	if armor > 0:
		overflow = armor - value
		remove_armor(value)
	
	if overflow != 0:
		value = overflow
	
	if value > hp:
		hp = 0
	else:
		hp = hp - value
	emit_signal("hp_damaged", value)

func add_hp(value: int):
	var total: int = hp + value
	if total < max_hp:
		hp = total
	else:
		hp = max_hp

func remove_armor(value: int):
	if value > armor:
		armor = 0
	else:
		armor = armor - value
	emit_signal("armor_damaged", value)

func add_armor(value: int):
	armor = armor + value
