extends Control

var player: Entity = Main.player
var enemy: Entity = Main.current_enemy

var PlayerNameLabel: Label
var PlayerLifeBar: ProgressBar
var PlayerArmorBar: ProgressBar

var EnemyNameLabel: Label
var EnemyLifeBar: ProgressBar
var EnemyArmorBar: ProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerNameLabel = $Panel/PlayerContainer/PlayerNameLabel
	PlayerLifeBar = $Panel/PlayerContainer/HBoxContainer/PlayerLifeBar
	PlayerArmorBar = $Panel/PlayerContainer/HBoxContainer2/PlayerArmorBar
	EnemyLifeBar = $Panel/EnemyContainer/HBoxContainer/EnemyLifeBar
	EnemyArmorBar = $Panel/EnemyContainer/HBoxContainer2/EnemyArmorBar
	EnemyNameLabel = $Panel/EnemyContainer/EnemyNameLabel
	
	PlayerNameLabel.text = player.name
	PlayerLifeBar.max_value = player.max_hp
	PlayerLifeBar.value = player.hp
	PlayerArmorBar.max_value = 50
	PlayerArmorBar.value = player.armor
	
	EnemyNameLabel.text = enemy.name
	EnemyLifeBar.max_value = enemy.max_hp
	EnemyLifeBar.value = enemy.hp
	EnemyArmorBar.max_value = 50
	EnemyArmorBar.value = enemy.armor
	
	player.hp_changed.connect(_on_player_hp_change)
	player.armor_changed.connect(_on_player_armor_change)
	
	enemy.hp_changed.connect(_on_enemy_hp_change)
	enemy.armor_changed.connect(_on_enemy_armor_change)	

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
#	pass

# TODO: Add labels for UI feedback for both player and enemy so that 
# player can see hp and armor changes
# for example, a label with text "-2" appears when player takes 2 damage

func _on_player_hp_change(value: int):
	PlayerLifeBar.value = player.hp

func _on_player_armor_change(value: int):
	PlayerArmorBar.value = player.armor

func _on_enemy_hp_change(value: int):
	EnemyLifeBar.value = enemy.hp

func _on_enemy_armor_change(value: int):
	EnemyArmorBar.value = enemy.armor
