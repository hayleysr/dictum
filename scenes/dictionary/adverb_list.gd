extends ItemList

var adverbs = ["ice", "dark", "fire", "air"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for adverb in adverbs:
		add_item(adverb, null, false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
