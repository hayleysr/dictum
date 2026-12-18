extends Control

var player: Entity = Main.player
var enemy: Entity = Main.current_enemy

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Panel/PlayerLifeBar.max_value = player.max_hp
	$Panel/PlayerLifeBar.value = player.hp
	
	$Panel/EnemyLifeBar.max_value = enemy.max_hp
	$Panel/EnemyLifeBar.value = enemy.hp
	$Panel/EnemyHpLabel.text = enemy.name + " Hit Points"
	
	player.hp_damaged.connect(_on_player_hp_change)
	enemy.hp_damaged.connect(_on_enemy_hp_change)

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
#	pass

func _on_player_hp_change(value: int):
	$Panel/PlayerLifeBar.value = player.hp

func _on_enemy_hp_change(value: int):
	print(value)
	$Panel/EnemyLifeBar.value = enemy.hp
