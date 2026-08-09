extends Node2D

@onready var themed_timer: Node2D = $ThemedTimer
@onready var instruction_label: RichTextLabel = $InstructionLabel
@onready var player: Node2D = $Player
@onready var pipes_container: Node2D = $PipesContainer
@onready var finish_line: Node2D = $FinishLine
@onready var audio_player: AudioStreamPlayer = $AudioPlayer

var player_velocity_y: float = 0.0
var gravity: float = 950.0
var flap_impulse: float = -380.0
var pipe_scroll_speed: float = 240.0
var game_over_handled: bool = false

func _ready() -> void:
	game_over_handled = false
	player_velocity_y = 0.0
	
	if themed_timer:
		themed_timer.timeout.connect(_on_timer_timeout)
		themed_timer.Timer(8.0)

func _process(delta: float) -> void:
	if game_over_handled:
		return
		
	# Flap input
	if Input.is_action_just_pressed("ui_accept") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		player_velocity_y = flap_impulse
		_play_sound("res://assets/sounds/click.wav")
		
	# Apply gravity & update player position
	player_velocity_y += gravity * delta
	if player:
		player.position.y += player_velocity_y * delta
		player.rotation = clamp(player_velocity_y * 0.002, -0.5, 0.8)
		
		# Floor/Ceiling bounds check
		if player.position.y > 600 or player.position.y < 20:
			_on_lose("CRASHED!")
			return

	# Scroll pipes to the left
	if pipes_container:
		for pipe in pipes_container.get_children():
			pipe.position.x -= pipe_scroll_speed * delta
			_check_pipe_collision(pipe)

	# Scroll finish line to the left
	if finish_line:
		finish_line.position.x -= pipe_scroll_speed * delta
		if player and finish_line.position.x <= player.position.x:
			_on_win()

func _check_pipe_collision(pipe: Node2D) -> void:
	if game_over_handled or not player:
		return
	var player_box = Rect2(player.position - Vector2(24, 24), Vector2(48, 48))
	
	# Top and Bottom pipe segments
	if pipe.has_node("TopPipe") and pipe.has_node("BottomPipe"):
		var top_rect = Rect2(pipe.position + pipe.get_node("TopPipe").position - Vector2(30, 200), Vector2(60, 200))
		var bot_rect = Rect2(pipe.position + pipe.get_node("BottomPipe").position - Vector2(30, 0), Vector2(60, 200))
		if player_box.intersects(top_rect) or player_box.intersects(bot_rect):
			_on_lose("HIT OBSTACLE!")

func _on_win() -> void:
	if game_over_handled:
		return
	game_over_handled = true
	if themed_timer and themed_timer.has_method("stop"):
		themed_timer.stop()
		
	if instruction_label:
		instruction_label.text = "[center][b][color=#76ff03][font_size=42]★ FLAPPY GARLIC CLEARED! ★[/font_size][/color][/b][/center]"
		
	_play_sound("res://assets/sounds/win.wav")
	var timer = get_tree().create_timer(1.0)
	await timer.timeout
	_return_to_level_scene()

func _on_lose(reason: String) -> void:
	if game_over_handled:
		return
	game_over_handled = true
	Global.lives -= 1
	print("[Minigame 4] Lose (%s)! Lives remaining: %d" % [reason, Global.lives])
	
	if instruction_label:
		instruction_label.text = "[center][b][color=#ff1744][font_size=42]%s LIFE LOST![/font_size][/color][/b]" % reason
		
	_play_sound("res://assets/sounds/lose.wav")
	var timer = get_tree().create_timer(1.2)
	await timer.timeout
	_return_to_level_scene()

func _on_timer_timeout() -> void:
	if not game_over_handled:
		_on_lose("TOO SLOW!")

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
