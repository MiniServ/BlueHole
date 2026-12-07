extends GridContainer


var selected_panel = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_get_inventory_weapon()

func _get_inventory_weapon():
	for weapon in Game.player.inventory.weapon.values():
		_create_item(weapon["name"], weapon["type"])

func _after_sell():
	selected_panel.clear()
	for child in get_children():
		remove_child(child)
		child.queue_free()
		
	_get_inventory_weapon()

func _create_item(item_name: String, item_type: String) -> void:
	var panel := Panel.new()
	panel.name = item_name
	panel.set_meta("item_name", item_name)
	panel.set_meta("item_type", item_type)
	panel.custom_minimum_size = Vector2(130, 130)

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
	button.pressed.connect(_on_iventory_item_button_pressed.bind(panel))
	
func _set_panel_style(panel: Panel, selected: bool) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#2c2f33")
	style.border_color = Color.WHITE if selected else Color("#2b2b2f")
	style.set_border_width_all(3)

	panel.add_theme_stylebox_override("panel", style)


func _on_iventory_item_button_mouse_entered(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent()
	parent.selected_item_name = panel.get_meta("item_name")
	parent._set_left_item_name(true, "weapon")
	_set_panel_style(panel, true)


func _on_iventory_item_button_mouse_exited(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent()
	if selected_panel.has(panel.name):
		parent.selected_item_name = panel.get_meta("item_name")
		parent._set_left_item_name(true, "weapon")
		return
	elif selected_panel.size() > 0:
		print(selected_panel.back())
		var panel_name = NodePath(selected_panel.back())
		parent.selected_item_name = get_node(panel_name).get_meta("item_name")
		parent._set_left_item_name(true, "weapon")
	else:
		parent.selected_item_name = ""
		parent._set_left_item_name(false, "")
		

	_set_panel_style(panel, false)


func _on_iventory_item_button_pressed(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent()
	var child = panel.get_child(0)
	if selected_panel.has(panel.get_meta("item_name")):
		selected_panel.erase(panel.get_meta("item_name"))
		parent.sell_item.erase(panel.get_meta("item_name"))
		_set_panel_style(panel, false)
		parent._remove_item(panel.get_meta("item_name"))
	else:
		selected_panel.append(panel.get_meta("item_name"))
		parent.sell_item[panel.get_meta("item_name")] = {}
		parent.sell_item[panel.get_meta("item_name")]["item_name"] = panel.get_meta("item_name")
		parent.sell_item[panel.get_meta("item_name")]["item_type"] = panel.get_meta("item_type")
		parent.sell_item[panel.get_meta("item_name")]["type"] = "weapon"
		_set_panel_style(panel, true)
		parent._create_item(panel.get_meta("item_name"), panel.get_meta("item_type"), "weapon")

func _remove_right_panel(panel: Panel):
	_on_iventory_item_button_pressed(panel)
	
