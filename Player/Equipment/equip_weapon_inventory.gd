extends GridContainer

var selected_panel = null

var another_equiped_panel: Array

var equiped_item = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_get_inventory_weapon()

func _get_inventory_weapon():
	for weapon in Game.player.inventory.weapon.values():
		_create_item(weapon["name"], weapon["type"])

func _reset_inven():
	for child in get_children():
		remove_child(child)
		child.queue_free()
		
	_get_inventory_weapon()

func _set_equiped_item(item_name1, item_name2, item_name3, item_name4, item_name5, num):
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent().get_parent()
	var item_name: Array
	item_name.append_array(["", item_name1, item_name2, item_name3, item_name4, item_name5])
	for i in range(1, 6):
		if i == num:
			if item_name[i] != "":
				selected_panel = get_node_or_null(item_name[i])
				selected_panel.set_meta("type", "equip")
				_set_panel_style(selected_panel, true)
				_set_label(selected_panel, i)
				parent.selected_item_name = selected_panel.get_meta("item_name")
				parent._set_middle_detail(selected_panel.get_meta("item_name"), "weapon")
			else:
				parent._set_middle_detail("", "no")
		else:
			if item_name[i] != "":
				another_equiped_panel.append(get_node_or_null(item_name[i]))
				var another_selected_panel = get_node_or_null(item_name[i])
				another_selected_panel.set_meta("type", "another_equip")
				_set_label(another_selected_panel, i)
	
	_set_item_order()
	
	if selected_panel != null:
		self.move_child(selected_panel, 0)

		for i in another_equiped_panel.size():
			self.move_child(another_equiped_panel[i], i+1)
	else:
		for i in another_equiped_panel.size():
			self.move_child(another_equiped_panel[i], i)
		

func _close():
	if selected_panel != null:
		_set_panel_style(selected_panel, false)
		selected_panel.set_meta("type", "normal")
		selected_panel = null
	
	
	if another_equiped_panel:
		for i in another_equiped_panel.size():
			_set_panel_style(another_equiped_panel[i], false)
			another_equiped_panel[i].set_meta("type", "normal")
		another_equiped_panel.clear()
	
	_set_item_order()

func _set_item_order():
	
	var items = self.get_children()

	items.sort_custom(func(a: Node, b: Node) -> bool:
		var type_order := {
			"aura": 0,
			"auto": 1,
			"direct": 2,
			"fall": 3,
			"homing": 4,
			"orbit": 5,
			"random": 6,
			"target": 7,
			"throw": 8,
		}

		return type_order.get(a.get_meta("item_type", ""), 999) \
			< type_order.get(b.get_meta("item_type", ""), 999)
			
		var name_a = str(a.get_meta("item_name", ""))
		var name_b = str(b.get_meta("item_name", ""))

		return name_a < name_b
	)

	for i in items.size():
		self.move_child(items[i], i)

func _create_item(item_name: String, item_type: String) -> void:
	var font = load("res://ui/font/MonaS12.ttf")
	var panel := Panel.new()
	panel.name = item_name
	panel.set_meta("item_name", item_name)
	panel.set_meta("item_type", item_type)
	panel.custom_minimum_size = Vector2(130, 130)
	
	var label := Label.new()
	label.name = "Label"
	label.visible = false
	label.position = Vector2(8, 4)
	label.add_theme_color_override("font_color", Color("8c734b"))
	var font_variation := FontVariation.new()
	font_variation.base_font = font
	font_variation.variation_embolden = 0.5
	label.add_theme_font_override("font", font_variation)

	var button := TextureButton.new()
	button.texture_normal = WeaponData.weapons[item_type].data[item_name]["texture"]
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	button.custom_minimum_size = Vector2(122, 122)
	
	panel.add_child(label)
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

func _set_label(panel: Panel, num: int):
	var label = panel.get_node("Label")
	label.visible = true
	label.text = str(num)
	

func _button_mouse_entered(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent().get_parent()
	parent.selected_item_name = panel.get_meta("item_name")
	parent._set_left_item_name(true, "weapon")
	_set_panel_style(panel, true)


func _button_mouse_exited(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent().get_parent()
	if selected_panel == panel:
		return
	elif selected_panel != null:
		parent.selected_item_name = selected_panel.get_meta("item_name")
		parent._set_left_item_name(true, "weapon")
	else:
		parent._set_left_item_name(false, "")
	
	
	_set_panel_style(panel, false)


func _button_pressed(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent().get_parent()
	if selected_panel != null and selected_panel != panel:
		_set_panel_style(selected_panel, false)
		selected_panel.set_meta("type", "normal")
	
	if selected_panel == panel:
		_set_panel_style(selected_panel, false)
		selected_panel.set_meta("type", "normal")
		selected_panel = null
		parent.selected_item_name = ""
		parent._set_middle_detail("", "no")
		return
	
	
	parent.selected_item_name = panel.get_meta("item_name")
	parent._set_middle_detail(panel.get_meta("item_name"), "weapon")
	selected_panel = panel
	_set_panel_style(panel, true)
