extends GridContainer


var selected_panel = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_get_inventory_accessories()

func _get_inventory_accessories():
	for accessories in FrontGlobal.inventory_resource["items"]["accessories"]:
		create_item(accessories["item_id"], accessories["item_type"], accessories["entry_id"])

func _after_sell():
	for child in get_children():
		remove_child(child)
		child.queue_free()
		
	#_load_inventory()
	FrontGlobal._snapshot_inventory()
	_get_inventory_accessories()

func create_item(item_id: String, item_type: String, entry_id: String) -> void:
	var panel := Panel.new()
	#panel.name = _make_unique_name(self, "Item")
	panel.name = entry_id
	panel.set_meta("entry_id", entry_id)
	panel.custom_minimum_size = Vector2(130, 130)

	var button := TextureButton.new()
	button.name = item_id
	button.set_meta("item_id", item_id)
	button.anchor_right = 1.0
	button.anchor_bottom = 1.0
	button.texture_normal  = FrontGlobal._set_item_texture(item_id)
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_SCALE
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.size_flags_vertical = Control.SIZE_EXPAND_FILL

	panel.add_child(button)
	add_child(panel)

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
