extends CanvasLayer

@onready var weapon_normal = $MarginContainer/Panel/WeaponButton/Weapon_Normal
@onready var weapon_over = $MarginContainer/Panel/WeaponButton/Weapon_Over
@onready var accessory_normal = $MarginContainer/Panel/AccessoryButton/Accessory_Normal
@onready var accessory_over = $MarginContainer/Panel/AccessoryButton/Accessory_Over
@onready var synchro_normal = $MarginContainer/Panel/SynchroButton/Synchro_Normal
@onready var synchro_over = $MarginContainer/Panel/SynchroButton/Synchro_Over
@onready var key_normal = $MarginContainer/Panel/KeyButton/Key_Normal
@onready var key_over = $MarginContainer/Panel/KeyButton/Key_Over

@onready var weapon_cont = $MarginContainer/Panel/VBoxContainer/ScrollContainer/WeaponContainer
@onready var accessory_cont = $MarginContainer/Panel/VBoxContainer/ScrollContainer/AccessoryContainer
@onready var synchro_cont = $MarginContainer/Panel/VBoxContainer/ScrollContainer/SynchroContainer
@onready var key_cont = $MarginContainer/Panel/VBoxContainer/ScrollContainer/KeyContainer

@onready var grid_aura = $MarginContainer/Panel/VBoxContainer/ScrollContainer/WeaponContainer/VBoxContainer/Aura
@onready var grid_auto = $MarginContainer/Panel/VBoxContainer/ScrollContainer/WeaponContainer/VBoxContainer/Autonomous
@onready var grid_direct = $MarginContainer/Panel/VBoxContainer/ScrollContainer/WeaponContainer/VBoxContainer/Directional
@onready var grid_fall = $MarginContainer/Panel/VBoxContainer/ScrollContainer/WeaponContainer/VBoxContainer/Fall
@onready var grid_homing = $MarginContainer/Panel/VBoxContainer/ScrollContainer/WeaponContainer/VBoxContainer/Homing
@onready var grid_orbit = $MarginContainer/Panel/VBoxContainer/ScrollContainer/WeaponContainer/VBoxContainer/Orbit
@onready var grid_random = $MarginContainer/Panel/VBoxContainer/ScrollContainer/WeaponContainer/VBoxContainer/Random
@onready var grid_target = $MarginContainer/Panel/VBoxContainer/ScrollContainer/WeaponContainer/VBoxContainer/Targeted
@onready var grid_throw = $MarginContainer/Panel/VBoxContainer/ScrollContainer/WeaponContainer/VBoxContainer/Throw
@onready var grid_accessory = $MarginContainer/Panel/VBoxContainer/ScrollContainer/AccessoryContainer/VBoxContainer/Accessory
@onready var grid_synchro = $MarginContainer/Panel/VBoxContainer/ScrollContainer/SynchroContainer/VBoxContainer/Synchro
@onready var grid_talisman = $MarginContainer/Panel/VBoxContainer/ScrollContainer/KeyContainer/VBoxContainer/Talisman

@onready var focus_texture = $MarginContainer/Panel/Panel/TextureRect
@onready var focus_label = $MarginContainer/Panel/Panel2/Label

@onready var item_name_text = $MarginContainer/Panel/VBoxContainer/MarginContainer/Item_Name

@onready var close_btn = $Close_Button

@onready var blocker = $Blocker

var click = ""

var saved = false

var selected_item_name = ""

var selected_panel: Panel = null

var holding_type = ""
var is_holding = false
var hold_time = 0.0
const hold_goal = 1.1

func _ready() -> void:
	blocker.visible = false
	_get_inventory_item()
	_on_weapon_button_pressed()
	_set_language()
	_set_left_item_name(false, "")
		
func _process(delta: float) -> void:
	#grid_aura.columns = floori(get_viewport().size.x / 320)
	
	if is_holding:
		hold_time += delta
		if hold_time >= hold_goal:
			is_holding = false
			if holding_type == "lock":
				_lock_item()

func _set_language():
	close_btn.text = LangData.system.system[LangData.language]["close"]

func _get_inventory_item():
	for weapon in Game.player.inventory.weapon.values():
		_create_item(weapon["name"], weapon["type"], weapon["lock"], "weapon")
		
	for accessory in Game.player.inventory.accessory.values():
		_create_item(accessory["name"], "", accessory["lock"], "accessory")
		
	for synchro in Game.player.inventory.synchro.values():
		_create_item(synchro["name"], "", synchro["lock"], "synchro")
	
	for grid in find_children("*", "GridContainer", true, false):
		grid.visible = grid.get_child_count() > 0

func _reset_item():
	for grid in find_children("*", "GridContainer", true, false):
		for child in grid.get_children():
			grid.remove_child(child)
			child.queue_free()
		
	_get_inventory_item()

func _on_weapon_button_mouse_entered() -> void:
	weapon_normal.visible = false
	weapon_over.visible = true


func _on_weapon_button_mouse_exited() -> void:
	if click == "weapon":
		pass
	else:
		weapon_normal.visible = true
		weapon_over.visible = false


func _on_weapon_button_pressed() -> void:
	weapon_normal.visible = false
	weapon_over.visible = true
	
	click = "weapon"
	_click_reset()
	
	weapon_cont.visible = true
	accessory_cont.visible = false
	synchro_cont.visible = false
	key_cont.visible = false
	if selected_panel != null:
		_on_inventory_item_button_pressed(selected_panel)


func _on_accessory_button_mouse_entered() -> void:
	accessory_normal.visible = false
	accessory_over.visible = true


func _on_accessory_button_mouse_exited() -> void:
	if click == "accessory":
		pass
	else:
		accessory_normal.visible = true
		accessory_over.visible = false


func _on_accessory_button_pressed() -> void:
	accessory_normal.visible = false
	accessory_over.visible = true
	
	click = "accessory"
	_click_reset()
	
	weapon_cont.visible = false
	accessory_cont.visible = true
	synchro_cont.visible = false
	key_cont.visible = false
	if selected_panel != null:
		_on_inventory_item_button_pressed(selected_panel)


func _on_synchro_button_mouse_entered() -> void:
	synchro_normal.visible = false
	synchro_over.visible = true


func _on_synchro_button_mouse_exited() -> void:
	if click == "synchro":
		pass
	else:
		synchro_normal.visible = true
		synchro_over.visible = false


func _on_synchro_button_pressed() -> void:
	synchro_normal.visible = false
	synchro_over.visible = true
	
	click = "synchro"
	_click_reset()
	
	weapon_cont.visible = false
	accessory_cont.visible = false
	synchro_cont.visible = true
	key_cont.visible = false
	if selected_panel != null:
		_on_inventory_item_button_pressed(selected_panel)

func _on_key_button_mouse_entered() -> void:
	key_normal.visible = false
	key_over.visible = true


func _on_key_button_mouse_exited() -> void:
	if click == "key":
		pass
	else:
		key_normal.visible = true
		key_over.visible = false


func _on_key_button_pressed() -> void:
	key_normal.visible = false
	key_over.visible = true
	
	click = "key"
	_click_reset()
	
	weapon_cont.visible = false
	accessory_cont.visible = false
	synchro_cont.visible = false
	key_cont.visible = true
	if selected_panel != null:
		_on_inventory_item_button_pressed(selected_panel)

func _click_reset():
	_on_weapon_button_mouse_exited()
	_on_accessory_button_mouse_exited()
	_on_synchro_button_mouse_exited()
	_on_key_button_mouse_exited()

func _bg_off():
	_on_weapon_button_pressed()


func _create_item(item_name: String, item_type: String, state: bool, type: String) -> void:
	var panel := Panel.new()
	panel.name = "item"
	panel.custom_minimum_size = Vector2(130, 130)
	panel.set_meta("item_name", item_name)
	panel.set_meta("item_type", item_type)
	panel.set_meta("type", type)

	var button := TextureButton.new()
	match type:
		"weapon": button.texture_normal = WeaponData.weapons[item_type].data[item_name]["texture"]
		"accessory": button.texture_normal = AccData.data[item_name]["texture"]
		"synchro": button.texture_normal = SyncData.data[item_name]["texture"]
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	button.custom_minimum_size = Vector2(122, 122)
	
	var panel_state := Panel.new()
	panel_state.name = "state"
	panel_state.custom_minimum_size = Vector2(130, 130)
	panel_state.set_meta("state", state)
	
	var style := StyleBoxTexture.new()
	style.texture = preload("res://Art/ui/ui_box/default_box_4.png")
	panel_state.add_theme_stylebox_override("panel", style)
	
	panel.add_child(panel_state)
	panel.add_child(button)
	match type:
		"weapon": 
			if item_type == "aura":
				grid_aura.add_child(panel)
				grid_aura.visible = true
			elif item_type == "auto":
				grid_auto.add_child(panel)
				grid_auto.visible = true
			elif item_type == "direct":
				grid_direct.add_child(panel)
				grid_direct.visible = true
			elif item_type == "fall":
				grid_fall.add_child(panel)
				grid_fall.visible = true
			if item_type == "homing":
				grid_homing.add_child(panel)
				grid_homing.visible = true
			elif item_type == "orbit":
				grid_orbit.add_child(panel)
				grid_orbit.visible = true
			elif item_type == "random":
				grid_random.add_child(panel)
				grid_random.visible = true
			elif item_type == "target":
				grid_target.add_child(panel)
				grid_target.visible = true
			elif item_type == "throw":
				grid_throw.add_child(panel)
				grid_throw.visible = true
		"accessory": grid_accessory.add_child(panel)
		"synchro": grid_synchro.add_child(panel)
	
	button.set_anchors_and_offsets_preset(
		Control.PRESET_CENTER,
		Control.PRESET_MODE_KEEP_SIZE
	)

	_set_panel_style(panel, false)
	match state:
		false: _set_item_state(panel, false)
		true:  _set_item_state(panel, true)
	
	button.gui_input.connect(_on_inventory_item_gui_input.bind(panel))
	button.mouse_entered.connect(_on_inventory_item_button_mouse_entered.bind(panel))
	button.mouse_exited.connect(_on_inventory_item_button_mouse_exited.bind(panel))
	button.pressed.connect(_on_inventory_item_button_pressed.bind(panel))
	
func _set_panel_style(panel: Panel, selected: bool) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#2c2f33")
	style.border_color = Color.WHITE if selected else Color("#2b2b2f")
	style.set_border_width_all(3)

	panel.add_theme_stylebox_override("panel", style)

func _set_item_state(panel: Panel, lock) -> void:
	var target = panel.get_node("state")
	if lock:
		target.visible = true
	else:
		target.visible = false

func _on_inventory_item_gui_input(event: InputEvent, panel: Panel) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			if event.pressed:
				if selected_panel != panel:
					_on_inventory_item_button_pressed(panel)
				blocker.visible = true
				_set_panel_style(panel, true)
				holding_type = "lock"
				var target = panel.get_node("state")
				if target.visible:
					Mouse._mouse_cursor_unlock()
				else:
					Mouse._mouse_cursor_lock()
				is_holding = true
				hold_time = 0.0
				#print("우클릭 누름: ", panel.name)
			else:
				blocker.visible = false
				holding_type = ""
				Mouse._mouse_cursor_default()
				is_holding = false
				hold_time = 0.0
				await get_tree().create_timer(0.05).timeout
				#print("우클릭 뗌: ", panel.name)

func _on_inventory_item_button_mouse_entered(panel: Panel) -> void:
	_set_panel_style(panel, true)
	selected_item_name = panel.get_meta("item_name")
	_set_left_item_name(true, panel.get_meta("type"))


func _on_inventory_item_button_mouse_exited(panel: Panel) -> void:
	if selected_panel == panel:
		return
	elif selected_panel != null:
		selected_item_name = selected_panel.get_meta("item_name")
		_set_left_item_name(true, panel.get_meta("type"))
	else:
		_set_left_item_name(false, "")

	_set_panel_style(panel, false)


func _on_inventory_item_button_pressed(panel: Panel) -> void:
	if selected_panel != null and selected_panel != panel:
		_set_panel_style(selected_panel, false)
	
	if selected_panel == panel:
		_set_panel_style(selected_panel, false)
		selected_panel = null
		focus_texture.texture = null
		focus_label.text = ""
		selected_item_name = ""
		_set_left_item_name(false, "")
		return
	
	selected_panel = panel
	selected_item_name = panel.get_meta("item_name")
	_set_left_item_name(true, panel.get_meta("type"))
	_set_panel_style(panel, true)

func _lock_item():
	holding_type = ""
	Mouse._mouse_cursor_default()
	var target = selected_panel.get_node("state")
	var item_name = selected_panel.get_meta("item_name")
	var type = selected_panel.get_meta("type")
	if target.visible:
		_set_item_state(selected_panel, false)
		Game.player._change_item_lock(item_name, type, false)
	else:
		_set_item_state(selected_panel, true)
		print("이름 :", item_name, "\n",  "타입 :", type)
		Game.player._change_item_lock(item_name, type, true)
	

	blocker.visible = false


func _set_left_item_name(selected, type):
	var lang_stat
	match type:
		"weapon": lang_stat = LangData.weapon.weapon_name.get(LangData.language)
		"accessory": lang_stat = LangData.accessory.accessory_name.get(LangData.language)
		"synchro": lang_stat = LangData.synchro.synchro_name.get(LangData.language)
	if selected:
		if lang_stat.get(selected_item_name) == null:
			item_name_text.text = "테스트 용 아이템"
		else:
			item_name_text.text = lang_stat.get(selected_item_name)
	else:
		item_name_text.text = ""


func _on_close_button_pressed() -> void:
	self.visible = false
	_on_weapon_button_pressed()
