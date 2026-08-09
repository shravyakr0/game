extends Control

@onready var stats_label: RichTextLabel = $VBoxContainer/StatsLabel
@onready var play_again_btn: Button = $VBoxContainer/PlayAgainButton
@onready var audio_player: AudioStreamPlayer = $AudioPlayer

func _ready() -> void:
	if stats_label:
		stats_label.text = "[center][b][color=#ffffff][font_size=24]MINIGAMES COMPLETED: %d / %d\nGARLIC LIVES REMAINING: %d / 5[/font_size][/color][/b][/center]" % [Global.minigames_done, Global.total_minigames, Global.lives]

	if play_again_btn:
		play_again_btn.pressed.connect(_on_play_again_pressed)

	if audio_player and ResourceLoader.exists("res://assets/sounds/win.wav"):
		audio_player.stream = load("res://assets/sounds/win.wav")
		audio_player.play()

func _on_play_again_pressed() -> void:
	Global.reset_game()
	if ResourceLoader.exists("res://scenes/title_screen.tscn"):
		get_tree().change_scene_to_file("res://scenes/title_screen.tscn")
	else:
		get_tree().change_scene_to_file("res://title_screen.tscn")
