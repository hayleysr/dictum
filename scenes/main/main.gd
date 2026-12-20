extends Control

var pw_dictionary = PowerWordDictionary.new()
var player = Entity.new(
	"Godot",
	"player",
	20, 
	"res://sprites/player_sprite.png", 
	[pw_dictionary.know])
var tod: String = "Day"
var current_enemy: Entity
var current_conversation: String = "Plot"
var chapter = -1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	escape_key()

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

func escape_key():
	if Input.is_action_just_pressed("escape"):
		get_tree().change_scene_to_file("res://scenes/MainMenu/main_menu.tscn")
