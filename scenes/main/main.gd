extends Control

var pw_dictionary = PowerWordDictionary.new()
var player = Entity.new("Godot", "player", 20, [pw_dictionary.know])

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#$LifeBar.max_value = player.max_hp
	#$LifeBar.value = player.hp


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
