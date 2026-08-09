extends Node2D

@onready var themed_timer: Node2D = $ThemedTimer
@onready var instruction_label: RichTextLabel = $InstructionLabel
@onready var count_label: RichTextLabel = $CountLabel
@onready var audio_player: AudioStreamPlayer = $AudioPlayer

var buttons_pressed: int = 0
var total_buttons: int = 4
var game_over_handled: bool = false

func _ready() -> void:
	buttons_pressed = 0
	game_over_handled = false
	_update_count_text()
	
	if themed_timer:
		themed_timer.timeout.connect(_on_timer_timeout)
		themed_timer.Timer(7.0)

func _on_button_clicked() -> void:
	if game_over_handled:
		return
	_play_sound("res://assets/sounds/click.wav")
	_update_count_text()
	
	if buttons_pressed >= total_buttons:
		_on_win()

func _update_count_text() -> void:
	if count_label:
		count_label.text = "[center][b][color=#ffd700][font_size=28]TARGETS CLICKED: %d / %d[/font_size][/color][/b][/center]" % [buttons_pressed, total_buttons]

func _on_win() -> void:
	if game_over_handled:
		return
	game_over_handled = true
	if themed_timer and themed_timer.has_method("stop"):
		themed_timer.stop()
		
	if instruction_label:
		instruction_label.text = "[center][b][color=#76ff03][font_size=42]★ QUICK CLICKS! CLEARED! ★[/font_size][/color][/b][/center]"
		
	_play_sound("res://assets/sounds/win.wav")
	var timer = get_tree().create_timer(1.0)
	await timer.timeout
	_return_to_level_scene()

func _on_timer_timeout() -> void:
	if game_over_handled:
		return
	game_over_handled = true
	Global.lives -= 1
	print("[Minigame 2] Timeout! Lives remaining: ", Global.lives)
	
	if instruction_label:
		instruction_label.text = "[center][b][color=#ff1744][font_size=42]OUT OF TIME! LIFE LOST![/font_size][/color][/b][/center]"
		
	_play_sound("res://assets/sounds/lose.wav")
	var timer = get_tree().create_timer(1.2)
	await timer.timeout
	_return_to_level_scene()

func _return_to_level_scene() -> void:
	if ResourceLoader.exists("res://scenes/level_scene.tscn"):
		get_tree().change_scene_to_file("res://scenes/level_scene.tscn")
	else:
		get_tree().change_scene_to_file("res://level_scene.tscn")

func _play_sound(path: String) -> void:
	if audio_player and ResourceLoader.exists(path):
		var stream = load(path)
		if stream:
			audio_player.stream = stream
			audio_player.play()
