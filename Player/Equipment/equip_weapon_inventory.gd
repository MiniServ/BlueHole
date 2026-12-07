extends GridContainer

var selected_panel = null

var another_equiped_panel: Array

var equiped_item = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_get_inventory_weapon()

func _get_inventory_weapon():
	for weapon in FrontGlobal.inventory_resource["items"]["weapons"]:
		create_item(weapon["item_id"], weapon["subtype"], weapon["entry_id"])

func _reset_inven():
	for child in get_children():
		remove_child(child)
		child.queue_free()
		
	#_load_inventory()
	FrontGlobal._snapshot_inventory()
	_get_inventory_weapon()

func _set_equiped_item(entry_id1, entry_id2, entry_id3, entry_id4, entry_id5, num):
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent().get_parent()
	var entry_id: Array
	entry_id.append_array(["", entry_id1, entry_id2, entry_id3, entry_id4, entry_id5])
	for i in range(1, 6):
		if i == num:
			if entry_id[i] != "":
				selected_panel = get_node_or_null(entry_id[i])
				selected_panel.set_meta("type", "equip")
				_set_panel_style(selected_panel, true)
				_set_label(selected_panel, i)
				parent.selected_entry_id = selected_panel.get_meta("entry_id")
				parent.selected_item_id = selected_panel.get_meta("item_id")
				parent._set_middle_detail(selected_panel.get_meta("item_id"), "weapons")
			else:
				parent._set_middle_detail("", "no")
		else:
			if entry_id[i] != "":
				another_equiped_panel.append(get_node_or_null(entry_id[i]))
				var another_selected_panel = get_node_or_null(entry_id[i])
				another_selected_panel.set_meta("type", "another_equip")
				_set_label(another_selected_panel, i)
				#_set_panel_style(another_selected_panel, true)
				#var button: TextureButton = another_selected_panel.get_node("Button")
				#button.disabled = true
				#button.mouse_filter = Control.MOUSE_FILTER_IGNORE
	
	_set_item_order()
	
	if selected_panel != null:
		self.move_child(selected_panel, 0)

		for i in another_equiped_panel.size():
			self.move_child(another_equiped_panel[i], i+1)
	else:
		for i in another_equiped_panel.size():
			self.move_child(another_equiped_panel[i], i)
		
			
	#print(another_equiped_panel)

func _close():
	if selected_panel != null:
		_set_panel_style(selected_panel, false)
		selected_panel.set_meta("type", "normal")
		selected_panel = null
	
	
	if another_equiped_panel:
		for i in another_equiped_panel.size():
			_set_panel_style(another_equiped_panel[i], false)
			another_equiped_panel[i].set_meta("type", "normal")
			var button: TextureButton = another_equiped_panel[i].get_node("Button")
			button.disabled = false
			button.mouse_filter = Control.MOUSE_FILTER_STOP
		another_equiped_panel.clear()
	
	_set_item_order()

func _set_item_order():
	
	var items = self.get_children()

	items.sort_custom(func(a: Node, b: Node) -> bool:
		var type_order := {
			"검": 0,
			"방패": 1,
			"도끼": 2,
		}

		return type_order.get(a.get_meta("item_type", ""), 999) \
			< type_order.get(b.get_meta("item_type", ""), 999)
			
		var name_a = str(a.get_meta("item_name", ""))
		var name_b = str(b.get_meta("item_name", ""))

		return name_a < name_b
	)

	for i in items.size():
		self.move_child(items[i], i)

func create_item(item_id: String, item_type: String, entry_id: String) -> void:
	var font = load("res://ui/font/MonaS12.ttf")
	var lang_stat = LangData.weapon_name.get(LangData.language)
	var panel := Panel.new()
	panel.name = entry_id
	panel.set_meta("entry_id", entry_id)
	panel.set_meta("item_id", item_id)
	panel.set_meta("item_type", item_type)
	if lang_stat.get(item_id) == null:
		panel.set_meta("item_name", "테스트 용 아이템")
	else:
		panel.set_meta("item_name", lang_stat.get(item_id))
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
	button.name = "Button"
	button.set_meta("item_id", item_id)
	button.anchor_right = 1.0
	button.anchor_bottom = 1.0
	button.texture_normal = FrontGlobal._set_item_texture(item_id)
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_SCALE
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.size_flags_vertical = Control.SIZE_EXPAND_FILL
	
	panel.add_child(label)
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

func _set_label(panel: Panel, num: int):
	var label = panel.get_node("Label")
	label.visible = true
	label.text = str(num)
	

func _button_mouse_entered(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent().get_parent()
	parent.selected_item_id = panel.get_meta("item_id")
	parent._set_left_item_name(true)
	_set_panel_style(panel, true)


func _button_mouse_exited(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent().get_parent()
	if selected_panel == panel:
		return
	elif selected_panel != null:
		parent.selected_item_id = selected_panel.get_meta("item_id")
		parent._set_left_item_name(true)
	else:
		parent._set_left_item_name(false)
		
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
		parent.selected_entry_id = ""
		parent.selected_item_id = ""
		parent._set_middle_detail("", "no")
		return
	
	
	parent.selected_entry_id = panel.get_meta("entry_id")
	parent.selected_item_id = panel.get_meta("item_id")
	parent._set_middle_detail(panel.get_meta("item_id"), "weapons")
	selected_panel = panel
	_set_panel_style(panel, true)
