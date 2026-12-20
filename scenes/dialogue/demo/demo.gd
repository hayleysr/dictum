extends Node2D

@export var dialogue_runner: YarnDialogueRunner

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if dialogue_runner == null:
		for child in get_children():
			if child is YarnDialogueRunner:
				dialogue_runner = child
				break
	dialogue_runner.dialogue_completed.connect(_on_dialogue_completed)
	var storage := dialogue_runner.variable_storage
	storage.set_value("$target", Main.current_conversation)
	storage.set_value("$chapter", Main.chapter)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_dialogue_completed() -> void:
	_jump_to_map()
	
func _jump_to_map() -> void:
	get_tree().change_scene_to_file("res://scenes/map/Map.tscn")
	
