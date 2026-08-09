extends Control

@onready var start_btn: Button = $VBoxContainer/StartButton
@onready var settings_btn: Button = $VBoxContainer/SettingsButton
@onready var quit_btn: Button = $VBoxContainer/QuitButton
@onready var settings_modal: Panel = $SettingsModal

func _ready() -> void:
	Global.reset_game()
	start_btn.pressed.connect(_on_start_pressed)
	settings_btn.pressed.connect(_on_settings_pressed)
	quit_btn.pressed.connect(_on_quit_pressed)
	if settings_modal:
		settings_modal.visible = false

func _on_start_pressed() -> void:
	Global.reset_game()
	if ResourceLoader.exists("res://scenes/level_scene.tscn"):
		get_tree().change_scene_to_file("res://scenes/level_scene.tscn")
	else:
		get_tree().change_scene_to_file("res://level_scene.tscn")

func _on_settings_pressed() -> void:
	if settings_modal:
		settings_modal.visible = !settings_modal.visible

func _on_close_settings_pressed() -> void:
	if settings_modal:
		settings_modal.visible = false

func _on_quit_pressed() -> void:
	get_tree().quit()
