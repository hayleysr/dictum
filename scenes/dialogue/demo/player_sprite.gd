extends Sprite2D

var player_texture = load("res://sprites/player_dialogue.png")

func _ready():
	set_process_input(true)
	texture = player_texture
	visible = false
	position = Vector2(200, 200)
	scale = Vector2(0.75, 0.75)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _yarn_command_show() -> void:
	visible = true
	
func _yard_command_hide() -> void:
	visible = false
