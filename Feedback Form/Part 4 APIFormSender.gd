#class_name ApiFeedbackSender 
extends Node

@export var api_url : String = "http://localhost/NyeDigitalGames/feedbackcollector.php"
@export var api_key : String = "dev-feedback-key-123"

@onready var http : HTTPRequest = HTTPRequest.new()

func _ready() -> void:
	add_child( http )

func send( payload : Dictionary ) -> Dictionary:
	var headers : PackedStringArray = PackedStringArray([
		"Content-Type: application/json",
		"Accept: application/json",
		"X-API-Key: %s" % api_key
	])

	var body : String = JSON.stringify( payload )

	var error : int = http.request(
		api_url,
		headers,
		HTTPClient.METHOD_POST,
		body
	)

	if error != OK:
		return {
			"ok" : false,
			"error" : "Request failed to start",
			"code" : error
		}

	var response = await http.request_completed
	return _parse_response( response )

func _parse_response( response : Array) -> Dictionary:
	var result : int = response[0]
	var code : int = response[1]
	# response[2] is just page header info
	var body_bytes : PackedByteArray = response[3]
	var body_text : String = body_bytes.get_string_from_utf8()

	var parsed = JSON.parse_string(body_text)

	return {
		"ok" : result == HTTPRequest.RESULT_SUCCESS and code >= 200 and code < 300,
		"http_code" : code,
		"response" : parsed if parsed != null else body_text
	}
