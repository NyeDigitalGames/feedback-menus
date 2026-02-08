extends Control

@onready var close_button: TextureButton = $CloseButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	close_button.pressed.connect( _close_box )
	pass # Replace with function body.

func _close_box () -> void:
	queue_free()
