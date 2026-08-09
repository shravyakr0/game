extends Node2D

signal garlic_collected

@onready var area: Area2D = $Area2D
@onready var texture_rect: TextureRect = $TextureRect
@onready var anim_player: AnimationPlayer = $AnimationPlayer

var collected: bool = false

func _ready() -> void:
	if area:
		area.area_entered.connect(_on_area_entered)
		area.body_entered.connect(_on_body_entered)
	if anim_player and anim_player.has_animation("float_idle"):
		anim_player.play("float_idle")

func _process(_delta: float) -> void:
	if collected or not area:
		return
	for overlapping_area in area.get_overlapping_areas():
		if overlapping_area.name == "PlayerArea" or overlapping_area.get_parent() is CharacterBody2D:
			_collect()
			return
	for overlapping_body in area.get_overlapping_bodies():
		if overlapping_body is CharacterBody2D:
			_collect()
			return

func _on_area_entered(_other_area: Area2D) -> void:
	if not collected:
		_collect()

func _on_body_entered(body: Node2D) -> void:
	if not collected and body is CharacterBody2D:
		_collect()

func _collect() -> void:
	if collected:
		return
	collected = true
	garlic_collected.emit()
	hide()
	queue_free()
