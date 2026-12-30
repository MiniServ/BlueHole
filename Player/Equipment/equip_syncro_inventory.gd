extends GridContainer


var selected_panel = null
var human_panel = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_get_inventory_synchro()

func _get_inventory_synchro():
	for synchro in Game.player.inventory.synchro.values():
		_create_item(synchro["name"])

func _reset_inven():
	for child in get_children():
		remove_child(child)
		child.queue_free()
		
	_get_inventory_synchro()

func _set_equiped_item(item_name):
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent().get_parent()
	selected_panel = get_node_or_null(item_name)
	selected_panel.set_meta("type", "equip")
	_set_panel_style(selected_panel, true)
	parent.selected_item_name = selected_panel.get_meta("item_name")
	parent._set_middle_detail(selected_panel.get_meta("item_name"), "synchro")
	
	_set_item_order()
	
	if selected_panel != null:
		self.move_child(selected_panel, 1)
	
	human_panel = get_node_or_null("human")
	self.move_child(human_panel, 0)

func _close():
	if selected_panel != null:
		_set_panel_style(selected_panel, false)
		selected_panel.set_meta("type", "normal")
		selected_panel = null
	
	_set_item_order()

func _set_item_order():
	
	var items = self.get_children()

	items.sort_custom(func(a: Node, b: Node) -> bool:
		#var type_order := {
			#"aura": 0,
			#"auto": 1,
			#"direct": 2,
			#"fall": 3,
			#"homing": 4,
			#"orbit": 5,
			#"random": 6,
			#"target": 7,
			#"throw": 8,
		#}
#
		#return type_order.get(a.get_meta("item_type", ""), 999) \
			#< type_order.get(b.get_meta("item_type", ""), 999)
			
		var name_a = str(a.get_meta("item_name", ""))
		var name_b = str(b.get_meta("item_name", ""))

		return name_a < name_b
	)

	for i in items.size():
		self.move_child(items[i], i)

func _create_item(item_name: String) -> void:
	var panel := Panel.new()
	panel.name = item_name
	panel.set_meta("item_name", item_name)
	panel.custom_minimum_size = Vector2(130, 130)

	var button := TextureButton.new()
	button.texture_normal = SyncData.data[item_name]["texture"]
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
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent().get_parent()
	parent.selected_item_name = panel.get_meta("item_name")
	parent._set_left_item_name(true, "synchro")
	_set_panel_style(panel, true)


func _button_mouse_exited(panel: Panel) -> void:
	var parent = get_parent().get_parent().get_parent().get_parent().get_parent().get_parent()
	if selected_panel == panel:
		return
	elif selected_panel != null:
		parent.selected_item_name = selected_panel.get_meta("item_name")
		parent._set_left_item_name(true, "synchro")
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
		_button_pressed(human_panel)
		return
	
	
	parent.selected_item_name = panel.get_meta("item_name")
	parent._set_middle_detail(panel.get_meta("item_name"), "synchro")
	selected_panel = panel
	_set_panel_style(panel, true)
