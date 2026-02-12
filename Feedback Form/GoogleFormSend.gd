class_name GoogleFormsSender extends Node

@onready var http: HTTPRequest = HTTPRequest.new()

func _ready() -> void:
	add_child(http)

func send(payload: Dictionary, config : FeedbackConfig) -> Dictionary:
	print(config.base_url)
	if config.base_url.is_empty():
		return { "ok": false, "error": "Base URL is empty" }

	var url : String = _build_url( payload, config )

	var error : int = http.request( url, PackedStringArray(), HTTPClient.METHOD_GET )
	if error != 0:
		return { "ok": false, "error": "Request failed to start" }

	var response = await http.request_completed
	var result : int = response[0]
	var code : int = response[1]

	var ok : bool = result == HTTPRequest.RESULT_SUCCESS and code >= 200 and code < 400
	return { "ok": ok, "code": code }

func _build_url( payload: Dictionary, config : FeedbackConfig ) -> String:
	var url : String = config.base_url

	# Always append with &entry.
	url += "&entry.%s=%s" % [config.entry_scene_name, _encode( payload.get( "scene_name", "") )]
	url += "&entry.%s=%s" % [config.entry_platform, _encode( payload.get( "platform", "") )]
	url += "&entry.%s=%s" % [config.entry_build_version, _encode( payload.get( "build_version", "") )]
	url += "&entry.%s=%s" % [config.entry_impact_level, _encode( payload.get( "impact_level", "") )]
	url += "&entry.%s=%s" % [config.entry_intent, _encode( payload.get( "intent", "") )]

	return url

func _encode( value : Variant ) -> String:
	return str( value ).uri_encode()
