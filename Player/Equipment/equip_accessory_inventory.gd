extends GridContainer


var selected_panel = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_get_inventory_accessories()

func _get_inventory_accessories():
	for accessory in Game.player.inventory.accessory.values():
		_create_item(accessory["name"])

func _after_sell():
	for child in get_children():
		remove_child(child)
		child.queue_free()
		
	#_load_inventory()
	_get_inventory_accessories()

func _create_item(item_name: String) -> void:
	var panel := Panel.new()
	panel.set_meta("item_name", item_name)
	panel.custom_minimum_size = Vector2(130, 130)

	var button := TextureButton.new()
	button.texture_normal = AccData.data[item_name]["texture"]
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	button.custom_minimum_size = Vector2(122, 122)

	panel.add_child(button)
	add_child(panel)
	
	button.set_anchors_and_offsets_preset(
		Control.PRESET_CENTER,
		Control.PRESET_MODE_KEEP_SIZE
	)

	_set_panel_style(panel, false)

	button.mouse_entered.connect(_button_mouse_entered.bind(panel))
	button.mouse_exited.connect(_button_mouse_exited.bind(panel))
	button.pressed.connect(_button_pressed.bind(panel))
	
func _set_panel_style(panel: Panel, selected: bool) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#2c2f33")
	style.border_color = Color("#8C734B") if selected else Color("#2b2b2f")
	style.set_border_width_all(3)

	panel.add_theme_stylebox_override("panel", style)


func _button_mouse_entered(panel: Panel) -> void:
	_set_panel_style(panel, true)


func _button_mouse_exited(panel: Panel) -> void:
	if selected_panel == panel:
		return

	_set_panel_style(panel, false)


func _button_pressed(panel: Panel) -> void:
	if selected_panel != null and selected_panel != panel:
		_set_panel_style(selected_panel, false)
	
	if selected_panel == panel:
		_set_panel_style(selected_panel, false)
		selected_panel = null
		return
	
	selected_panel = panel
	_set_panel_style(panel, true)
