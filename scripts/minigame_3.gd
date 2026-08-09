extends Node2D

@onready var themed_timer: Node2D = $ThemedTimer
@onready var instruction_label: RichTextLabel = $InstructionLabel
@onready var count_label: RichTextLabel = $CountLabel
@onready var player_cannon: Node2D = $PlayerCannon
@onready var lasers_container: Node2D = $LasersContainer
@onready var ufos_container: Node2D = $UFOsContainer
@onready var audio_player: AudioStreamPlayer = $AudioPlayer

var ufos_destroyed: int = 0
var total_ufos: int = 4
var game_over_handled: bool = false
var cannon_speed: float = 450.0
var can_shoot: bool = true

func _ready() -> void:
	ufos_destroyed = 0
	game_over_handled = false
	_update_count_text()
	
	if themed_timer:
		themed_timer.timeout.connect(_on_timer_timeout)
		themed_timer.Timer(8.0)

func _process(delta: float) -> void:
	if game_over_handled:
		return
		
	# Move player cannon horizontally
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0 and player_cannon:
		player_cannon.position.x = clamp(player_cannon.position.x + direction * cannon_speed * delta, 60.0, 1092.0)
		
	# Shoot laser on Space / Accept
	if Input.is_action_just_pressed("ui_accept") and can_shoot:
		_shoot_laser()

	# Move existing lasers up
	if lasers_container:
		for laser in lasers_container.get_children():
			laser.position.y -= 700.0 * delta
			if laser.position.y < 0:
				laser.queue_free()
			else:
				_check_laser_hits(laser)

	# Move UFOs left/right
	if ufos_container:
		for ufo in ufos_container.get_children():
			if ufo.has_meta("speed_x"):
				var sx = ufo.get_meta("speed_x")
				ufo.position.x += sx * delta
				if ufo.position.x < 60 or ufo.position.x > 1092:
					ufo.set_meta("speed_x", -sx)

func _shoot_laser() -> void:
	if not player_cannon or not lasers_container:
		return
	
	_play_sound("res://assets/sounds/click.wav")
	
	var laser = ColorRect.new()
	laser.size = Vector2(8, 24)
	laser.color = Color(0.0, 0.9, 1.0, 1.0) # Cyan laser
	laser.position = Vector2(player_cannon.position.x - 4, player_cannon.position.y - 30)
	lasers_container.add_child(laser)
	
	can_shoot = false
	var timer = get_tree().create_timer(0.2)
	await timer.timeout
	can_shoot = true

func _check_laser_hits(laser: ColorRect) -> void:
	if not ufos_container:
		return
	var laser_rect = Rect2(laser.position, laser.size)
	for ufo in ufos_container.get_children():
		var ufo_rect = Rect2(ufo.position - Vector2(30, 30), Vector2(60, 60))
		if laser_rect.intersects(ufo_rect):
			laser.queue_free()
			ufo.queue_free()
			ufos_destroyed += 1
			_play_sound("res://assets/sounds/pickup.wav")
			_update_count_text()
			if ufos_destroyed >= total_ufos:
				_on_win()
			break

func _update_count_text() -> void:
	if count_label:
		count_label.text = "[center][b][color=#ffd700][font_size=28]UFOs DESTROYED: %d / %d[/font_size][/color][/b][/center]" % [ufos_destroyed, total_ufos]

func _on_win() -> void:
	if game_over_handled:
		return
	game_over_handled = true
	if themed_timer and themed_timer.has_method("stop"):
		themed_timer.stop()
		
	if instruction_label:
		instruction_label.text = "[center][b][color=#76ff03][font_size=42]★ SPACE INVADERS CLEARED! ★[/font_size][/color][/b][/center]"
		
	_play_sound("res://assets/sounds/win.wav")
	var timer = get_tree().create_timer(1.0)
	await timer.timeout
	_return_to_level_scene()

func _on_timer_timeout() -> void:
	if game_over_handled:
		return
	game_over_handled = true
	Global.lives -= 1
	print("[Minigame 3] Timeout! Lives remaining: ", Global.lives)
	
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
