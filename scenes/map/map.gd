extends Control

var tod: String = "Day"
var battle = preload("res://scenes/battle/battle.tscn")
var demo = preload("res://scenes/dialogue/demo/demo.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass

func change_tod() -> void:
	match tod:
		"Dawn":
			tod = "Day"
		"Day":
			tod = "Twilight"
		"Twilight":
			tod = "Night"
		"Night":
			tod = "Dawn"

func instantiate_battle(enemy_sprite: String) -> void:
	var instance = battle.instantiate()
	
	#var background: Sprite2D = Sprite2D.new()
	#background.scale = Vector2(720, 480)
	#match tod:
	#	# TODO: Replace background images with our own art
	#	"Dawn":
	#		background.texture = load("res://scenes/map/dawn.jpg")
	#	"Day":
	#		background.texture = load("res://scenes/map/day.jpg")
	#	"Twilight":
	#		background.texture = load("res://scenes/map/twilight.jpg")
	#	"Night":
	#		background.texture = load("res://scenes/map/night.jpg")
	#instance.add_child(background)
	
	var sprite: Sprite2D = Sprite2D.new()
	sprite.texture = load(enemy_sprite)
	sprite.position = Vector2(464, 100)
	sprite.scale = Vector2(1.5, 1.5)
	instance.add_child(sprite)
	
	get_tree().change_scene_to_node(instance)
	
func instantiate_2pdialogue(player_sprite, npc_sprite) -> void:
	var instance = demo.instantiate()
	var playerSprite = Sprite2D.new()
	var npcSprite = Sprite2D.new()
	playerSprite.texture = load(player_sprite)
	npcSprite.texture = load(npc_sprite)
	instance.add_child(playerSprite)
	instance.add_child(npcSprite)
	get_tree().change_scene_to_node(instance)
	

func _on_tut_node_pressed() -> void:
	var sprite = "res://scenes/battle/enemy_sprite.png"
	instantiate_battle(sprite)
	change_tod()
	
func _on_dialogue_node_pressed() -> void:
	var farul = "res://characters/npc/farul/farul.png"
	var protag = "res://characters/player/protag.png"
	instantiate_2pdialogue(protag, farul)
	change_tod()
