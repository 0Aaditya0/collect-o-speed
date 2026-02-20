extends Label

@onready var deaths: Label = %deaths


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	deaths.text = "Deaths: " + str(Global.death_count)
