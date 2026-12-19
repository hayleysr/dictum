extends Control

var battle = preload("res://scenes/battle/battle.tscn")
var demo = preload("res://scenes/dialogue/demo/demo.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass

func instantiate_battle(enemy: Entity) -> void:
	Main.current_enemy = enemy
	get_tree().change_scene_to_node(battle.instantiate())

func instantiate_2pdialogue(player_sprite, npc_sprite) -> void:
	var instance = demo.instantiate()
	var playerSprite = Sprite2D.new()
	var npcSprite = Sprite2D.new()
	playerSprite.texture = load(player_sprite)
	npcSprite.texture = load(npc_sprite)
	instance.add_child(playerSprite)
	instance.add_child(npcSprite)
	get_tree().change_scene_to_node(instance)

func _on_test_node_pressed() -> void:
	instantiate_battle(Entity.new(
		"Bandit",
		"enemy",
		10,
		"res://sprites/enemy_sprite.png",
		[Main.pw_dictionary.wound])
	)

func _on_dialogue_node_pressed() -> void:
	var farul = "res://characters/npc/farul/farul.png"
	var protag = "res://characters/player/protag.png"
	instantiate_2pdialogue(protag, farul)
