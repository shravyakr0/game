extends Node2D

signal timeout

@onready var label: RichTextLabel = $TimeLabel

var time_remaining: float = 0.0
var is_running: bool = false
var hack_active: bool = false
var time_scale_applied: bool = false
const HACK_ACTION: String = "hack_time"
const HACK_SCALE: float = 0.33

func Timer(start_time: float) -> void:
	time_remaining = start_time
	is_running = true
	hack_active = false
	_update_time_scale(false)

func stop() -> void:
	is_running = false
	hack_active = false
	_update_time_scale(false)

func _process(delta: float) -> void:
	if is_running:
		hack_active = Input.is_action_pressed(HACK_ACTION)
		if hack_active:
			_update_time_scale(true)
			delta *= HACK_SCALE
		else:
			_update_time_scale(false)

		time_remaining = max(0.0, time_remaining - delta)
		if time_remaining <= 0.0:
			is_running = false
			time_remaining = 0.0
			timeout.emit()
			_update_time_scale(false)

	if label:
		var display_val: float = max(0.0, time_remaining)
		var color_hex: String = "#40c4ff" if hack_active else "#76ff03" if display_val > 3.0 else "#ff1744"
		label.text = "[center][b][color=%s][font_size=32]TIME: %.1fs[/font_size][/color][/b][/center]" % [color_hex, display_val]
		if hack_active:
			label.text += "\n[center][color=#40c4ff][font_size=20]HACK TIME ACTIVE[/font_size][/color][/center]"

func _update_time_scale(enabled: bool) -> void:
	if enabled and not time_scale_applied:
		Engine.time_scale = HACK_SCALE
		time_scale_applied = true
	elif not enabled and time_scale_applied:
		Engine.time_scale = 1.0
		time_scale_applied = false
