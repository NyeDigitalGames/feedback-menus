class_name FeedbackConfig extends Resource

enum Mode { GOOGLE_FORMS, API }

@export var mode: Mode = Mode.GOOGLE_FORMS

@export var game_name: String = ""
@export var game_version: String = ""

# Google Forms
@export_category("Google Forms Info")
@export var base_url: String = ""
@export var entry_scene_name: String = ""
@export var entry_platform: String = ""
@export var entry_build_version: String = ""
@export var entry_impact_level: String = ""
@export var entry_intent: String = ""

# API
@export_category("API Info")
@export var api_url: String = ""
@export var api_key: String = ""  # optional
