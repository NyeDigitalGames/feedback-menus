class_name GoogleFormSender extends Node

@export var base_url: String = ""

@export_category("Google Form Entries")
@export var entry_scene_name : String = ""
@export var entry_platform : String = ""
@export var entry_build_version : String = ""
@export var entry_impact_level : String = ""
@export var entry_intent : String = ""

@onready var http: HTTPRequest = HTTPRequest.new()

func _ready() -> void:
	add_child( http )
	
func send( payload : Dictionary ) -> Dictionary:
	if base_url.is_empty():
		return { "ok" : false, "error" : "Base URL is empty" }

	var url : String = _build_url( payload )

	var error : int = http.request( url, PackedStringArray(), HTTPClient.METHOD_GET )
	if error != 0:
		return { "ok" : false, "error" : "Request failed to start" }

	var response = await http.request_completed
	var result : int = response[0]
	var code : int = response[1]

	var ok : bool = result == HTTPRequest.RESULT_SUCCESS and code >= 200 and code < 400
	return { "ok" : ok, "code" : code }
	
func _build_url( payload : Dictionary ) -> String:
	var url : String = base_url

	# Always append with &entry.
	url += "&entry.%s=%s" % [entry_scene_name, _encode( payload.get( "scene_name", "") )]
	url += "&entry.%s=%s" % [entry_platform, _encode( payload.get( "platform", "") )]
	url += "&entry.%s=%s" % [entry_build_version, _encode( payload.get( "build_version", "") )]
	url += "&entry.%s=%s" % [entry_impact_level, _encode( payload.get( "impact_level", "") )]
	url += "&entry.%s=%s" % [entry_intent, _encode( payload.get( "intent", "") )]

	return url
	
func _encode( value : Variant ) -> String:
	return str( value ).uri_encode()
