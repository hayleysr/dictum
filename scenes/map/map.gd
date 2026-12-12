extends Control

var battle = preload("res://scenes/battle/battle.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func instantiate_battle(enemy_sprite) -> void:
	var instance = battle.instantiate()
	var sprite = Sprite2D.new()
	sprite.texture = load(enemy_sprite)
	instance.add_child(sprite)
	get_tree().change_scene_to_node(instance)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_tut_node_pressed() -> void:
	var sprite = "res://scenes/battle/enemy_sprite.png"
	instantiate_battle(sprite)
	
