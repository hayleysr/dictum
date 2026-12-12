extends ItemList

var nouns = ["self", "shield", "wall"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for noun in nouns:
		add_item(noun, null, false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
