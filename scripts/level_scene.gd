extends Control

@onready var garlic_container: HBoxContainer = $GarlicContainer
@onready var level_label: RichTextLabel = $LevelLabel
@onready var timer_label: RichTextLabel = $TimerLabel

var countdown_time: float = 5.0
var countdown_active: bool = true

func _ready() -> void:
	countdown_time = 5.0
	countdown_active = true
	_run_countdown()

func _run_countdown() -> void:
	var timer = get_tree().create_timer(5.0)
	await timer.timeout
	countdown_active = false
	_advance_scene()

func _advance_scene() -> void:
	if Global.lives <= 0:
		if ResourceLoader.exists("res://scenes/game_over_screen.tscn"):
			get_tree().change_scene_to_file("res://scenes/game_over_screen.tscn")
		else:
			get_tree().change_scene_to_file("res://scenes/title_screen.tscn")
		return

	if Global.minigames_done < Global.total_minigames:
		var current_index = Global.minigames_done
		Global.minigames_done += 1
		
		var target_scene = ""
		match current_index:
			0:
				target_scene = "res://scenes/minigame_1.tscn"
			1:
				target_scene = "res://scenes/Minigame_2.tscn" # Exact required case-sensitive name
			2:
				target_scene = "res://scenes/minigame_3.tscn"
			3:
				target_scene = "res://scenes/minigame_4.tscn"
			_:
				target_scene = "res://scenes/done_screen.tscn"
				
		if not ResourceLoader.exists(target_scene):
			# Fallback if root path
			var alt_scene = target_scene.replace("res://scenes/", "res://")
			if ResourceLoader.exists(alt_scene):
				target_scene = alt_scene
				
		get_tree().change_scene_to_file(target_scene)
	else:
		if ResourceLoader.exists("res://scenes/done_screen.tscn"):
			get_tree().change_scene_to_file("res://scenes/done_screen.tscn")
		else:
			get_tree().change_scene_to_file("res://scenes/title_screen.tscn")

func _process(delta: float) -> void:
	if countdown_active:
		countdown_time = max(0.0, countdown_time - delta)
	
	if timer_label:
		timer_label.text = "[center][b][color=#ffd700][font_size=36]NEXT GAME IN: %.1fs[/font_size][/color][/b][/center]" % countdown_time
		
	if level_label:
		var next_stage = min(Global.minigames_done + 1, Global.total_minigames)
		level_label.text = "[center][b][color=#ffffff][font_size=48]STAGE %d / %d[/font_size][/color][/b][/center]" % [next_stage, Global.total_minigames]

	# Update garlic life icons visibility using match/case on Global.lives
	if garlic_container:
		var garlics = garlic_container.get_children()
		match Global.lives:
			5:
				_set_garlic_visibility(garlics, 5)
			4:
				_set_garlic_visibility(garlics, 4)
			3:
				_set_garlic_visibility(garlics, 3)
			2:
				_set_garlic_visibility(garlics, 2)
			1:
				_set_garlic_visibility(garlics, 1)
			_:
				_set_garlic_visibility(garlics, 0)

func _set_garlic_visibility(garlics: Array, visible_count: int) -> void:
	for i in range(garlics.size()):
		if i < visible_count:
			garlics[i].visible = true
		else:
			garlics[i].visible = false
