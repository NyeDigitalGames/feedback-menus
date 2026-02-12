#class_name FeedbackCollector 
extends Control

const THANKYOU_BOX = preload("uid://dtqg8qjd1gtsf")
#PART 3
#const GOOGLE_FORM_SENDER = preload("uid://dyfo1nx3ndcj4")

#PART 4
#const API_FORM_SENDER = preload("uid://c4o7lahhnqgbs")

@onready var info_field : TextEdit = $VBoxContainer3/TextEdit
@onready var submit_button : TextureButton = $SubmitButton

@export var impact_buttons : ButtonGroup
@export_category("Manual Overrides")
@export var build_version: String = ProjectSettings.get_setting(
	"application/config/version","unknown"
	)
@export var scene_name_override : String = ""

var selected_impact_level: int = 4

func _ready() -> void:
	impact_buttons.pressed.connect( _on_impact_pressed )
	submit_button.pressed.connect( _on_submit_pressed )

func _get_scene_name() -> String:
	if scene_name_override != "":
		return scene_name_override
	if get_tree().current_scene:
		return get_tree().current_scene.name
	return "Unknown"

func _on_impact_pressed( button: TextureButton ) -> void:
	selected_impact_level = int( button.name )

func _build_payload() -> Dictionary:
	return {
		# Hidden auto generated values
		"scene_name" : _get_scene_name(),
		"platform" : OS.get_name(),
		"build_version" : build_version,

		# Player input
		"impact_level" : selected_impact_level,
		"intent" : info_field.text.strip_edges(),

		# Time of Report
		"timestamp_unix" : Time.get_unix_time_from_system()
	}
	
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
	print(payload)
	
	#PART 3
	#var google = GOOGLE_FORM_SENDER.instantiate()
	#add_child( google )
	#var result = await google.send( payload )
#
	#if result.get( "ok", false ):
		#print ("Sent. Thank you.")
	#else:
		#print ("Failed (%s)" % str(result.get( "code", "no code" )))
		#print("Google Forms submit failed: ", result)
	#google.queue_free()
	
	#PART 4
	#var api_sender = API_FORM_SENDER.instantiate()
	#add_child( api_sender )
	#var result = await api_sender.send( payload )
#
	#if result.ok:
		#print ("Feedback sent. Thank you.")
	#else:
		#print("Send failed (%s)" % result.http_code)
		#print("API error:", result)
	#api_sender.queue_free()
	
	var thanks = THANKYOU_BOX.instantiate()
	add_sibling( thanks )
	queue_free()
	
