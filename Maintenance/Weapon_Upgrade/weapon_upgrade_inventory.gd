extends GridContainer


var selected_panel = null

var old_item_name = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#_load_inventory()
	_get_inventory_weapon()
	
#func _load_inventory():
	#var load_result: Dictionary = Api.data.load_inventory(FrontGlobal.inventory_id)
	#var load_inventory_resource: Dictionary = load_result.get("resource", {}) if load_result.get("resource", {}) is Dictionary else {}
	#Api.inventory.apply_inventory_resource(load_inventory_resource)

func _get_inventory_weapon():
	for weapon in Game.player.inventory.weapon.values():
		_create_item(weapon["name"], weapon["type"])

func _reset_inven():
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent()
	selected_panel = null
	parent._remove_up_item()
	for child in get_children():
		remove_child(child)
		child.queue_free()
		
	#_load_inventory()
	_get_inventory_weapon()

func _create_item(item_name: String, item_type: String) -> void:
	var panel := Panel.new()
	panel.name = item_name
	panel.custom_minimum_size = Vector2(130, 130)
	panel.set_meta("item_name", item_name)
	panel.set_meta("item_type", item_type)

	var button := TextureButton.new()
	button.texture_normal = WeaponData.weapons[item_type].data[item_name]["texture"]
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

	button.mouse_entered.connect(_on_iventory_item_button_mouse_entered.bind(panel))
	button.mouse_exited.connect(_on_iventory_item_button_mouse_exited.bind(panel))
	button.pressed.connect(_on_iventory_right_item_button_pressed.bind(panel))
	
func _set_panel_style(panel: Panel, selected: bool) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#2c2f33")
	style.border_color = Color.WHITE if selected else Color("#2b2b2f")
	style.set_border_width_all(4)

	panel.add_theme_stylebox_override("panel", style)


func _on_iventory_item_button_mouse_entered(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent()
	if selected_panel != null:
		old_item_name = parent.selected_item_name
		
	_set_panel_style(panel, true)
	parent.selected_item_name = panel.get_meta("item_name")
	parent._set_left_item_name(true)


func _on_iventory_item_button_mouse_exited(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent()
	if selected_panel == panel:
		return
	elif selected_panel != null:
		parent.selected_item_name = old_item_name
		parent._set_left_item_name(true)
	else:
		parent._set_left_item_name(false)
		
	_set_panel_style(panel, false)



func _on_iventory_right_item_button_pressed(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent()
	if selected_panel != null and selected_panel != panel:
		_set_panel_style(selected_panel, false)
	
	if selected_panel == panel:
		_set_panel_style(panel, false)
		parent._remove_up_item()
		selected_panel = null
		return
	
	selected_panel  = panel
	_set_panel_style(panel, true)
	parent._set_up_item(panel.get_meta("item_name"), panel.get_meta("item_type"))
		
	#if selected_panel.has(panel.name):
		#selected_panel.erase(panel.name)
		#_set_panel_style(panel, false)
		#parent._remove_up_item()
	#else:
		#selected_panel.append(panel.name)
		#_set_panel_style(panel, true)
		#parent._set_up_item(panel.get_meta("entry_id"), panel.get_meta("item_id"))
