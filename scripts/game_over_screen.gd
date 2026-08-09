extends Control

@onready var stats_label: RichTextLabel = $VBoxContainer/StatsLabel
@onready var retry_btn: Button = $VBoxContainer/RetryButton
@onready var audio_player: AudioStreamPlayer = $AudioPlayer

func _ready() -> void:
	if stats_label:
		stats_label.text = "[center][b][color=#e0e0e0][font_size=24]STAGE REACHED: STAGE %d / %d\nFINAL LIVES: 0 / 5[/font_size][/color][/b][/center]" % [min(Global.minigames_done + 1, Global.total_minigames), Global.total_minigames]

	if retry_btn:
		retry_btn.pressed.connect(_on_retry_pressed)

	if audio_player and ResourceLoader.exists("res://assets/sounds/lose.wav"):
		audio_player.stream = load("res://assets/sounds/lose.wav")
		audio_player.play()

func _on_retry_pressed() -> void:
	Global.reset_game()
	if ResourceLoader.exists("res://scenes/title_screen.tscn"):
		get_tree().change_scene_to_file("res://scenes/title_screen.tscn")
	else:
		get_tree().change_scene_to_file("res://title_screen.tscn")
