extends Control

#재화
@onready var stone_after = $StoneContainer/Stone_After

@onready var storebuyapply = $StoreBuyApplyButton

@onready var storebuyapply_normal = $StoreBuyApplyButton/StoreBuyApply_Normal
@onready var storebuyapply_over = $StoreBuyApplyButton/StoreBuyApply_Over
@onready var storebuyapply_text = $StoreBuyApplyButton/StoreBuyApply_Text
@onready var storebuycancel_normal = $StoreBuyCancelButton/StoreBuyCancel_Normal
@onready var storebuycancel_over = $StoreBuyCancelButton/StoreBuyCancel_Over
@onready var storebuycancel_text =  $StoreBuyCancelButton/StoreBuyCancel_Text

@onready var store_buy_grid = $ScrollContainer/MarginContainer/GridContainer

@onready var item_name_text = $Item_Name

var selected_panel: Panel = null

var used_coin = 0

var inventory_item: Array = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_set_initial()
	
func _set_initial():
	_after_sell()
	_get_need_stone(false)
	_set_left_item_name(false, "", "")

func _set_item():
	var item: Array = Game.maintenance.buy_sell._set_item()
	var selled_item: Array = Game.maintenance.buy_sell._set_selled_item()
	var locked_item: Array = Game.maintenance.buy_sell._set_locked_item()
	if !item.is_empty():
		for i in item:
			_create_store_item(i["name"], i["item_type"], i["type"], "normal")
	
	if !selled_item.is_empty():
		for i in selled_item:
			_create_store_item(i["name"], i["item_type"], i["type"], "selled")
	
	if !locked_item.is_empty():
		for i in locked_item:
			_create_store_item(i["name"], i["item_type"], i["type"], "locked")
			
	_set_item_order()

func _set_item_order():
	
	var items = store_buy_grid.get_children()

	items.sort_custom(func(a: Node, b: Node) -> bool:
		var type_order := {
			"normal": 0,
			"locked": 1,
			"selled": 2,
		}

		return type_order.get(a.get_meta("type", ""), 999) \
			< type_order.get(b.get_meta("type", ""), 999)
	)

	for i in items.size():
		store_buy_grid.move_child(items[i], i)

func _after_sell():
	inventory_item.clear()
	for child in store_buy_grid.get_children():
		store_buy_grid.remove_child(child)
		child.queue_free()
	
	_set_item()
	

func _get_need_stone(selected):
	used_coin = Game.player.soulstone
	if selected:
		used_coin -= Game.player.currency._buy_item_cost(selected_panel.get_meta("item_name"), selected_panel.get_meta("item_type"), selected_panel.get_meta("type"), false)
	
	stone_after.text = str(used_coin)
	
	if used_coin < 0:
		stone_after.add_theme_color_override("font_color", Color.RED)
	else:
		stone_after.add_theme_color_override("font_color", Color(0.549, 0.451, 0.294))

#구매
func _on_store_buy_apply_button_mouse_entered() -> void:
	if not storebuyapply.disabled:
		storebuyapply_normal.visible = false
		storebuyapply_over.visible = true
		storebuyapply_text.add_theme_color_override("font_color", Color(0.549, 0.451, 0.294))


func _on_store_buy_apply_button_mouse_exited() -> void:
	storebuyapply_normal.visible = true
	storebuyapply_over.visible = false
	storebuyapply_text.add_theme_color_override("font_color", Color.WHITE)


func _on_store_buy_apply_button_pressed() -> void:
	Game.maintenance._buy_item(selected_panel.get_meta("item_name"), selected_panel.get_meta("item_type"), selected_panel.get_meta("type"))
	selected_panel.queue_free()
	_create_store_item(selected_panel.get_meta("item_name"), selected_panel.get_meta("item_type"), selected_panel.get_meta("type"), "selled")
	storebuyapply.disabled = true
	get_parent().get_parent().get_parent()._get_stone()
	_get_need_stone(false)
	_set_left_item_name(false, "", "")


func _on_store_buy_cancel_button_mouse_entered() -> void:
	storebuycancel_normal.visible = false
	storebuycancel_over.visible = true
	storebuycancel_text.add_theme_color_override("font_color", Color(0.549, 0.451, 0.294))


func _on_store_buy_cancel_button_mouse_exited() -> void:
	storebuycancel_normal.visible = true
	storebuycancel_over.visible = false
	storebuycancel_text.add_theme_color_override("font_color", Color.WHITE)


func _on_store_buy_cancel_button_pressed() -> void:
	if selected_panel:
		_on_store_right_item_button_pressed(selected_panel)


func _create_store_item(item_name: String, item_type: String, type: String, panel_type: String) -> void:
	var panel := Panel.new()
	panel.custom_minimum_size = Vector2(130, 130)
	panel.set_meta("panel_type", panel_type)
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
	if panel_type == "locked":
		button.modulate.a = 0.2
		
	panel.add_child(button)
	
	if panel_type == "selled":
		var x_panel := Panel.new()
		x_panel.custom_minimum_size = Vector2(130, 130)
		panel.add_child(x_panel)
		_set_panel_style_selled(x_panel)
		
	store_buy_grid.add_child(panel)
	
	button.set_anchors_and_offsets_preset(
		Control.PRESET_CENTER,
		Control.PRESET_MODE_KEEP_SIZE
	)
	
	match panel_type:
		"normal": 
			_set_panel_style(panel, false)
			button.mouse_entered.connect(_on_store_item_button_mouse_entered.bind(panel))
			button.mouse_exited.connect(_on_store_item_button_mouse_exited.bind(panel))
			button.pressed.connect(_on_store_right_item_button_pressed.bind(panel))
		"locked": _set_panel_style_locked(panel)

func _on_store_item_button_mouse_entered(panel: Panel) -> void:
	_set_left_item_name(true, panel.get_meta("item_name"), panel.get_meta("type"))
	_set_panel_style(panel, true)

func _on_store_item_button_mouse_exited(panel: Panel) -> void:
	if selected_panel == panel:
		_set_left_item_name(true, selected_panel.get_meta("item_name"), selected_panel.get_meta("type"))
		return
	elif selected_panel != null:
		_set_left_item_name(true, selected_panel.get_meta("item_name"), selected_panel.get_meta("type"))
	else:
		_set_left_item_name(false, "", "")
		

	_set_panel_style(panel, false)

func _on_store_right_item_button_pressed(panel: Panel) -> void:
	if selected_panel != null and selected_panel != panel:
		_set_panel_style(selected_panel, false)
	
	if selected_panel == panel:
		_set_panel_style(selected_panel, false)
		selected_panel = null
		storebuyapply.disabled = true
		_get_need_stone(false)
		_set_left_item_name(false, "", "")
		return
	
	selected_panel  = panel
	_set_panel_style(panel, true)
	_get_need_stone(true)
	if used_coin >= 0:
		storebuyapply.disabled = false
	_set_left_item_name(true, panel.get_meta("item_name"), selected_panel.get_meta("type"))
	

	
func _set_panel_style(panel: Panel, selected: bool) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#2c2f33")
	style.border_color = Color.WHITE if selected else Color("#2b2b2f")
	style.set_border_width_all(4)

	panel.add_theme_stylebox_override("panel", style)
	
func _set_panel_style_selled(panel: Panel) -> void:
	var style := StyleBoxTexture.new()
	style.texture = preload("res://Art/ui/Strore_ui_box.png")
	style.region_rect = Rect2(2450, 316, 263, 263)
	

	panel.add_theme_stylebox_override("panel", style)
	
func _set_panel_style_locked(panel: Panel) -> void:
	var style := StyleBoxTexture.new()
	style.texture = preload("res://Art/ui/Strore_ui_box.png")
	style.region_rect = Rect2(2848, 316, 263, 263)

	panel.add_theme_stylebox_override("panel", style)


func _set_left_item_name(selected, selected_item_name, type):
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
