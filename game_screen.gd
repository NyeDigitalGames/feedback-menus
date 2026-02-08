extends Control

@export var feedback_form : PackedScene

@onready var bug_button: TextureButton = $BugButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bug_button.pressed.connect( _bug_report_requested )
	pass # Replace with function body.

func _bug_report_requested () -> void:
	var bugform = feedback_form.instantiate()
	add_child(bugform)
