extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass

func _on_start_pressed() -> void:
	emit_signal("game_started")
	get_tree().change_scene_to_file("res://scenes/map/Map.tscn")

func _on_options_pressed() -> void:
	print("options")

func _on_exit_pressed() -> void:
	get_tree().quit()
