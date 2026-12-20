extends Control

var battle = preload("res://scenes/battle/battle.tscn")
var demo = preload("res://scenes/dialogue/demo/demo.tscn")

@export var options_container: VBoxContainer

enum SceneType {PLOT, FREE, BATTLE}
var sceneOrder = [
	SceneType.PLOT, 		# learn know
	SceneType.BATTLE,		# battle an npc
	SceneType.PLOT,			# learn farul
	SceneType.FREE			# random chat
]
var scene_options = [
	"Farul",
	"Layth",
	"Hermie",
	"Silus"
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
# Called every time the node enters the scene tree.
func _enter_tree():
	if options_container == null:
		for child in get_children():
			if child is VBoxContainer:
				options_container = child
				break
	_instantiate_nodes()

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
	
func _instantiate_nodes():
	increment_chapter()
	match (sceneOrder[Main.chapter]):
		SceneType.PLOT:
			var button = Button.new()
			button.text = "TALK"
			button.pressed.connect(_on_dialogue_node_pressed.bind("Plot"))
			options_container.add_child(button)
		SceneType.FREE:
			var options_array = []
			for i in range(2):
				var remaining_options = scene_options
				remaining_options.shuffle()
				options_array.push_back(remaining_options.pop_back())
			options_array.push_back("NPC")
			for i in options_array.size():
				var button = Button.new()
				button.text = options_array[i]
				button.pressed.connect(_on_dialogue_node_pressed.bind(options_array[i]))
				options_container.add_child(button)
		SceneType.BATTLE:
			var button = Button.new()
			button.text = "BATTLE"
			button.pressed.connect(_on_test_node_pressed)
			options_container.add_child(button)

func increment_chapter():
	if(Main.chapter < sceneOrder.size() -1):
		Main.chapter += 1

func instantiate_battle(enemy: Entity) -> void:
	Main.current_enemy = enemy
	get_tree().change_scene_to_node(battle.instantiate())

func instantiate_dialogue(target: String) -> void:
	var instance = demo.instantiate()
	Main.current_conversation = target
	get_tree().change_scene_to_node(instance)

func _on_test_node_pressed() -> void:
	instantiate_battle(Entity.new(
		"Bandit",
		"enemy",
		10,
		"res://sprites/bandit.png",
		[Main.pw_dictionary.wound])
	)

func _on_dialogue_node_pressed(target: String) -> void:
	instantiate_dialogue(target)
