extends Control

@onready var close_button: TextureButton = $CloseButton
@onready var label: Label = $VBoxContainer2/Label

var output_label : String = "Thank you for helping us 
make this game better!
"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	close_button.pressed.connect( _close_box )
	label.text = output_label
	pass # Replace with function body.

func _close_box () -> void:
	queue_free()
