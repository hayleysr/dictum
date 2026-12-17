extends ItemList

var player: Entity = Main.player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.vocabulary.new_word.connect(_on_new_word)
	for word in Main.player.vocabulary.known_words:
		add_item(word.name, null, false)

func _on_new_word(word: Word) -> void:
	# So that the dictionary can stay up-to-date mid-battle
	add_item(word.name, null, false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
