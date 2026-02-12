class_name FeedbackCollector extends Control

const THANKYOU_BOX = preload("uid://dtqg8qjd1gtsf")

@onready var info_field : TextEdit = $VBoxContainer3/TextEdit
@onready var submit_button : TextureButton = $SubmitButton

#PART 5
@export var config: FeedbackConfig

@export var impact_buttons : ButtonGroup
@export_category("Manual Overrides")
@export var build_version: String = ProjectSettings.get_setting(
	"application/config/version",
	"unknown"
)
@export var scene_name_override : String = ""

var _google_sender: GoogleFormsSender = preload("res://Feedback Form/GoogleFormSend.tscn").instantiate()
var _api_sender: ApiFeedbackSender = preload("res://Feedback Form/APIFormSend.tscn").instantiate()

var selected_impact_level: int = 4

func _ready() -> void:
	impact_buttons.pressed.connect( _on_impact_pressed )
	submit_button.pressed.connect( _on_submit_pressed )

func _on_impact_pressed( button: TextureButton ) -> void:
	# Brute force Erase "Button" to get an Integer
	selected_impact_level = int( button.name.erase(0,6) )

func _validate_ready_to_submit() -> bool:
	var valid = (
		info_field.text.strip_edges().length() != 0  # Change this if you want a min length of typed feedback.
	)
	return valid

func _on_submit_pressed() -> void:
	if !_validate_ready_to_submit():
		return
	submit_button.disabled=true
	var payload : Dictionary = _build_payload()

	# For Debugging
	print("Feedback payload:")
	print(JSON.stringify( payload, "\t"))
 
	var result: Dictionary
	print (config.mode)
	if config and config.mode == FeedbackConfig.Mode.GOOGLE_FORMS:
		add_child(_google_sender)
		result = await _google_sender.send(payload, config)
		_google_sender.queue_free()
	else:
		add_child(_api_sender)
		result = await _api_sender.send(payload, config)
		_api_sender.queue_free()
	print(result)
	var thanks = THANKYOU_BOX.instantiate()
	if result.get("ok", false):
		print("Sent. Thank you.", false)
	else:
		printerr("Failed to send.", true)
		thanks.output_label = "Failed to send.\n\nTry agian later."
	add_sibling( thanks )
	queue_free()

func _build_payload() -> Dictionary:
	return {
		# Hidden auto generated values
		"scene_name": _get_scene_name(),
		"platform": OS.get_name(),
		"build_version": build_version,

		# Player input
		"impact_level": selected_impact_level,
		"intent": info_field.text.strip_edges(),

		# Time of Report
		"timestamp_unix": Time.get_unix_time_from_system()
	}

func _get_scene_name() -> String:
	if scene_name_override != "":
		return scene_name_override

	if get_tree().current_scene:
		return get_tree().current_scene.name

	return "Unknown"
