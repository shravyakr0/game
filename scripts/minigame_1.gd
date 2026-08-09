extends Node2D

@onready var themed_timer: Node2D = $ThemedTimer
@onready var instruction_label: RichTextLabel = $InstructionLabel
@onready var score_label: RichTextLabel = $ScoreLabel
@onready var audio_player: AudioStreamPlayer = $AudioPlayer

var garlic_collected_count: int = 0
var total_garlic_needed: int = 3
var game_over_handled: bool = false

func _ready() -> void:
	garlic_collected_count = 0
	game_over_handled = false
	_update_score_text()
	
	# Connect garlic pickups in scene
	for child in get_children():
		if child.has_signal("garlic_collected"):
			child.garlic_collected.connect(_on_garlic_collected)
			
	if themed_timer:
		themed_timer.timeout.connect(_on_timer_timeout)
		themed_timer.Timer(10.0)

func _on_garlic_collected() -> void:
	if game_over_handled:
		return
	garlic_collected_count += 1
	_play_sound("res://assets/sounds/pickup.wav")
	_update_score_text()
	
	if garlic_collected_count >= total_garlic_needed:
		_on_win()

func _update_score_text() -> void:
	if score_label:
		score_label.text = "[center][b][color=#ffd700][font_size=28]GARLIC: %d / %d[/font_size][/color][/b][/center]" % [garlic_collected_count, total_garlic_needed]

func _on_win() -> void:
	if game_over_handled:
		return
	game_over_handled = true
	if themed_timer and themed_timer.has_method("stop"):
		themed_timer.stop()
		
	if instruction_label:
		instruction_label.text = "[center][b][color=#76ff03][font_size=42]★ CLEARED! ★[/font_size][/color][/b][/center]"
		
	_play_sound("res://assets/sounds/win.wav")
	var timer = get_tree().create_timer(1.0)
	await timer.timeout
	_return_to_level_scene()

func _on_timer_timeout() -> void:
	if game_over_handled:
		return
	game_over_handled = true
	Global.lives -= 1
	print("[Minigame 1] Timeout! Lives remaining: ", Global.lives)
	
	if instruction_label:
		instruction_label.text = "[center][b][color=#ff1744][font_size=42]TOO SLOW! LIFE LOST![/font_size][/color][/b][/center]"
		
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
