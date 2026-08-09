extends TextureButton

func _ready() -> void:
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	if not visible:
		return
	hide()
	var parent_node = get_parent()
	if parent_node and "buttons_pressed" in parent_node:
		parent_node.buttons_pressed += 1
		if parent_node.has_method("_on_button_clicked"):
			parent_node._on_button_clicked()
