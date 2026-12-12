extends ItemList

var verbs = ["know", "slash", "punch"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for verb in verbs:
		add_item(verb, null, false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
