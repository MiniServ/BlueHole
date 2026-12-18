extends Control
#재화
@onready var stone_container = $StoneContainer
@onready var stone_after = $StoneContainer/Stone_After

@onready var before_name_text = $Right_Panel/Right_Under_Upgrade_Panel/HBox_Before_Name/Before_Name
@onready var before_atk_text = $Right_Panel/Right_Under_Upgrade_Panel/HBox_Before_Attack/Before_Attack_Text
@onready var before_amount_text = $Right_Panel/Right_Under_Upgrade_Panel/HBox_Before_Amount/Before_Amount_Text
@onready var after_name_text = $Right_Panel/Right_Under_Upgrade_Panel/Right_Under_Upgrade_After_Panel/HBox_After_Name/After_Name
@onready var after_atk_text = $Right_Panel/Right_Under_Upgrade_Panel/Right_Under_Upgrade_After_Panel/HBox_After_Attack/After_Attack_Text
@onready var after_amount_text = $Right_Panel/Right_Under_Upgrade_Panel/Right_Under_Upgrade_After_Panel/HBox_After_Amount/After_Amount_Text

@onready var before_upgrade = $Right_Panel/Right_Under_Upgrade_Panel/HBox_Before_Name/Before_Upgrade
@onready var before_atk = $Right_Panel/Right_Under_Upgrade_Panel/HBox_Before_Attack/Before_Attack
@onready var before_amount = $Right_Panel/Right_Under_Upgrade_Panel/HBox_Before_Amount/Before_Amount
@onready var after_upgrade = $Right_Panel/Right_Under_Upgrade_Panel/Right_Under_Upgrade_After_Panel/HBox_After_Name/After_Upgrade
@onready var after_atk = $Right_Panel/Right_Under_Upgrade_Panel/Right_Under_Upgrade_After_Panel/HBox_After_Attack/After_Attack
@onready var after_amount = $Right_Panel/Right_Under_Upgrade_Panel/Right_Under_Upgrade_After_Panel/HBox_After_Amount/After_Amount

@onready var right_under_text = $Right_Panel/Right_Under_Panel/Right_Under_Text

@onready var right_under_upgrade_panel = $Right_Panel/Right_Under_Upgrade_Panel
@onready var right_under_upgrade_after_panel = $Right_Panel/Right_Under_Upgrade_Panel/Right_Under_Upgrade_After_Panel
@onready var right_under_upgrade_max_text = $Right_Panel/Right_Under_Upgrade_Panel/Right_Under_Upgrade_MAX
@onready var right_under_panel = $Right_Panel/Right_Under_Panel

@onready var weaponup_panel = $Right_Panel/Panel/WeaponUpPanel
@onready var weaponup_btn = $Right_Panel/WeaponUpButton
@onready var weaponup_normal = $Right_Panel/WeaponUpButton/WeaponUp_Normal
@onready var weaponup_over = $Right_Panel/WeaponUpButton/WeaponUp_Over
@onready var weaponup_texture = $Right_Panel/Panel/WeaponUpTexture

@onready var storeup_weapon = $Left_Panel/MarginContainer/VBoxContainer/ScrollContainer/Store_Up_Weapon_Inventory

@onready var item_name_text = $Left_Panel/MarginContainer/VBoxContainer/Item_Name

@onready var right_panel = $Right_Panel
@onready var left_panel = $Left_Panel

var selected_item_name = ""

var max_level = 9

var item_max = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_set_right_under(false)
	_set_left_item_name(false)

func _set_stone(use):
	if !use or item_max:
		stone_container.visible = false
		return
		
	stone_container.visible = true
	var cost = 0
	cost += Game.player.currency._weapon_upgrade_cost(false, selected_item_name)
	
	var after_stone = Game.player.soulstone - cost
	
	stone_after.text = str(after_stone)
	
func _set_language():
	var lang_stat = LangData.weapon.weapon_up.get(LangData.language)
	var lang_stat2 = LangData.weapon.weapon_name.get(LangData.language)
	
	before_name_text.text = lang_stat2.get(selected_item_name) + " +"
	before_atk_text.text = lang_stat.get("watk") + " : "
	before_amount_text.text = lang_stat.get("amount") + " : "
	after_name_text.text = lang_stat2.get(selected_item_name) + " +"
	after_atk_text.text = lang_stat.get("watk") + " : "
	after_amount_text.text = lang_stat.get("amount") + " : "
	

func _set_right_under(selected):
	var lang_stat = LangData.weapon.weapon_up.get(LangData.language)
	if selected:
		right_under_upgrade_after_panel.visible = false
		right_under_upgrade_max_text.visible = true
	else:
		right_under_text.text = lang_stat.get("unselect")
		right_under_upgrade_panel.visible = false
		right_under_panel.visible = true

func _upgrade_preview():
	right_under_upgrade_panel.visible = true
	right_under_upgrade_after_panel.visible = true
	right_under_upgrade_max_text.visible = false
	right_under_panel.visible = false
	
	var current_preview: Dictionary = Game.maintenance.weapon._get_weapon_upgrade(selected_item_name, 0)
	var next_preview: Dictionary = Game.maintenance.weapon._get_weapon_upgrade(selected_item_name, 1)
	
	before_upgrade.text = str(int(current_preview["lv"]))
	before_atk.text = str(current_preview["atk"])
	before_amount.text = str(current_preview["cnt"])
	after_upgrade.text = str(next_preview["lv"])
	after_atk.text = str(next_preview["atk"])
	after_amount.text = str(next_preview["cnt"])
	
	if current_preview["lv"] == max_level:
		_set_right_under(true)
		item_max = true
		weaponup_btn.disabled = true
	else:
		item_max = false
		weaponup_btn.disabled = false
	
	
func _sell_button_pressed():
	storeup_weapon._reset_inven()
	
func _other_button_pressed():
	_remove_up_item()
	_sell_inventory_control(false, true)

#무기 강화
func _on_weapon_up_button_mouse_entered() -> void:
	if selected_item_name == "" or item_max:
		return
		
	weaponup_normal.visible = false
	weaponup_over.visible = true


func _on_weapon_up_button_mouse_exited() -> void:
	if selected_item_name == "" or item_max:
		return
		
	weaponup_normal.visible = true
	weaponup_over.visible = false


func _on_weapon_up_button_pressed() -> void:
	if selected_item_name == "" or item_max:
		return
		
	Game.maintenance._weapon_upgrade(selected_item_name)
	get_parent().get_parent().get_parent()._get_stone()
	_upgrade_preview()
	_set_stone(true)


func _on_weapon_up_texture_button_mouse_entered() -> void:
	weaponup_panel.visible = true


func _on_weapon_up_texture_button_mouse_exited() -> void:
	weaponup_panel.visible = false


func _on_weapon_up_texture_button_pressed() -> void:
	if left_panel.position.x < -1397:
		_sell_inventory_control(true, false)
	elif left_panel.position.x > -1397:
		_sell_inventory_control(false, false)

func _sell_inventory_control(show, other_press):
	var tween = create_tween()
	if other_press:
		right_panel.visible = false
	if show:
		if left_panel.position.x < -1397:
			get_parent().get_parent().get_parent().blocker.visible = true
			tween.tween_property(left_panel, "position:x", -728, 0.2)
	else:
		if left_panel.position.x > -1397:
			get_parent().get_parent().get_parent().blocker.visible = true
			tween.tween_property(left_panel, "position:x", -1398, 0.2)
	await get_tree().create_timer(0.2).timeout
	if other_press:
		self.visible = false
		right_panel.visible = true
	get_parent().get_parent().get_parent().blocker.visible = false

func _set_up_item(item_name: String, item_type: String):
	selected_item_name = item_name
	weaponup_texture.texture = WeaponData.weapons[item_type].data[item_name]["texture"]
	weaponup_btn.disabled = false
	_set_language()
	_set_left_item_name(true)
	_upgrade_preview()
	_set_stone(true)

func _remove_up_item():
	selected_item_name = ""
	weaponup_btn.disabled = true
	_set_stone(false)
	_set_right_under(false)
	_set_left_item_name(false)
	weaponup_texture.texture = null

func _set_left_item_name(selected):
	var lang_stat = LangData.weapon.weapon_name.get(LangData.language)
	if selected:
		if lang_stat.get(selected_item_name) == null:
			item_name_text.text = "테스트 용 아이템"
		else:
			item_name_text.text = lang_stat.get(selected_item_name)
	else:
		item_name_text.text = ""
		


func _on_button_pressed() -> void:
	if selected_item_name == "" or Game.player.inventory.weapon[selected_item_name]["lv"] == 0:
		return
		
	Game.maintenance._reset_weapon_upgrade(selected_item_name)
	get_parent().get_parent().get_parent()._get_stone()
	storeup_weapon._on_iventory_right_item_button_pressed(storeup_weapon.selected_panel)
