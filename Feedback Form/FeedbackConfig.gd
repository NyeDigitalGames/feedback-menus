class_name FeedbackConfig extends Resource

enum Mode { GOOGLE_FORMS, API }

@export var mode: Mode = Mode.GOOGLE_FORMS

@export var game_name: String = ""
@export var game_version: String = ""

# Google Forms
@export var google_base_url: String = ""  # formResponse?submit=Submit... base
@export var entry_category: String = ""
@export var entry_message: String = ""
@export var entry_email: String = ""
@export var entry_context: String = ""    # optional (level/scene/build id)

# API
@export var api_url: String = ""
@export var api_key: String = ""  # optional
