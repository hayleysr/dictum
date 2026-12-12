extends ItemList

# TODO: Make dictionary accessible so that known_words can be stored there instead
var known_words = ["know"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for word in known_words:
		add_item(word, null, false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
