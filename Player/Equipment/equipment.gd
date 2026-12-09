extends CanvasLayer

@onready var weapon_name_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/Weapon_Name
@onready var weapon_skill_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer/Skill_Text
@onready var weapon_type_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer/Weapon_Type
@onready var weapon_engcost_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer2/Eng_Cost_Text
@onready var weapon_atk_type_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer2/Weapon_Atk_Type
@onready var weapon_weight_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer3/Weight_Text
@onready var weapon_atk_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer/ATK_Text
@onready var weapon_scale_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer/Scale_Text
@onready var weapon_critical_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer3/Critical_Text
@onready var weapon_special_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer4/VBoxContainer/Special
@onready var weapon_special_desc1_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer4/VBoxContainer/Special_Desc1
@onready var weapon_special_desc2_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer4/VBoxContainer/Special_Desc2
@onready var weapon_special_desc3_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer4/VBoxContainer/Special_Desc3

@onready var weapon_eng_cost_value = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer2/Eng_Cost_Value
@onready var weapon_weight_value = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer3/Weight_Value
@onready var weapon_atk_value = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer/ATK_Value
@onready var weapon_scale_value = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer/Scale_Value
@onready var weapon_critical_value = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer3/Critical_value

@onready var char_data_text = $MarginContainer/Panel/Character_Data
@onready var level_text = $MarginContainer/Panel/Player_Desc/Level/Label
@onready var stone_text = $MarginContainer/Panel/Player_Desc/Soul/Label
@onready var hp_text = $MarginContainer/Panel/Player_Desc/HP/Label
@onready var eng_text = $MarginContainer/Panel/Player_Desc/Energy/Label
@onready var sp_text = $MarginContainer/Panel/Player_Desc/Stamina/Label
@onready var ms_text = $MarginContainer/Panel/Player_Desc/Move_Speed/Label
@onready var defense_text = $MarginContainer/Panel/Player_Desc/Defense/Label
@onready var atk_text = $MarginContainer/Panel/Player_Desc/ATK/Label
@onready var absorb_text = $MarginContainer/Panel/Player_Desc/Aborb/Label
@onready var adapt_text = $MarginContainer/Panel/Player_Desc/Adapt/Label
@onready var luck_text = $MarginContainer/Panel/Player_Desc/Lcuk/Label
@onready var weight_text = $MarginContainer/Panel/Player_Desc/Weight/Label
@onready var reroll_text = $MarginContainer/Panel/Player_Desc/Reroll/Label
@onready var reduce_rate_text = $MarginContainer/Panel/Player_Desc/Reduce_Rate/Label
@onready var slow_text = $MarginContainer/Panel/Player_Desc/Slow/Label
@onready var poison_text = $MarginContainer/Panel/Player_Desc/Poison/Label
@onready var burn_text = $MarginContainer/Panel/Player_Desc/Burn/Label
@onready var frost_text = $MarginContainer/Panel/Player_Desc/Frost/Label
@onready var dark_text = $MarginContainer/Panel/Player_Desc/Dark/Label
@onready var confuse_text = $MarginContainer/Panel/Player_Desc/Confuse/Label
@onready var electric_text = $MarginContainer/Panel/Player_Desc/Electric/Label
@onready var death_text = $MarginContainer/Panel/Player_Desc/Death/Label

@onready var level_value = $MarginContainer/Panel/Player_Desc/Level/Label2
@onready var stone_value = $MarginContainer/Panel/Player_Desc/Soul/Label2
@onready var hp_value = $MarginContainer/Panel/Player_Desc/HP/Label2
@onready var eng_value = $MarginContainer/Panel/Player_Desc/Energy/Label2
@onready var sp_value = $MarginContainer/Panel/Player_Desc/Stamina/Label2
@onready var ms_value = $MarginContainer/Panel/Player_Desc/Move_Speed/Label2
@onready var defense_value = $MarginContainer/Panel/Player_Desc/Defense/Label2
@onready var atk_value = $MarginContainer/Panel/Player_Desc/ATK/Label2
@onready var absorb_value = $MarginContainer/Panel/Player_Desc/Aborb/Label2
@onready var adapt_value = $MarginContainer/Panel/Player_Desc/Adapt/Label2
@onready var luck_value = $MarginContainer/Panel/Player_Desc/Lcuk/Label2
@onready var weight_value = $MarginContainer/Panel/Player_Desc/Weight/Label2
@onready var reroll_value = $MarginContainer/Panel/Player_Desc/Reroll/Label2
@onready var reduce_rate_value = $MarginContainer/Panel/Player_Desc/Reduce_Rate/Label2
@onready var slow_value = $MarginContainer/Panel/Player_Desc/Slow/Label2
@onready var poison_value = $MarginContainer/Panel/Player_Desc/Poison/Label2
@onready var burn_value = $MarginContainer/Panel/Player_Desc/Burn/Label2
@onready var frost_value = $MarginContainer/Panel/Player_Desc/Frost/Label2
@onready var dark_value = $MarginContainer/Panel/Player_Desc/Dark/Label2
@onready var confuse_value = $MarginContainer/Panel/Player_Desc/Confuse/Label2
@onready var electric_value = $MarginContainer/Panel/Player_Desc/Electric/Label2
@onready var death_value = $MarginContainer/Panel/Player_Desc/Death/Label2

@onready var potion_name_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion/Potion_Name
@onready var potion_amount_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion/MarginContainer/VBoxContainer/HBoxContainer2/Potion_Amount_Text
@onready var potion_value_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion/MarginContainer/VBoxContainer/HBoxContainer3/Potion_Value_Text

@onready var weapon1_panel = $MarginContainer/Panel/Weapon1
@onready var weapon1_normal = $MarginContainer/Panel/Weapon1/Weapon1/Weapon1_Normal
@onready var weapon1_over = $MarginContainer/Panel/Weapon1/Weapon1/Weapon1_Over
@onready var weapon1_texture = $MarginContainer/Panel/Weapon1/Weapon1/Weapon1_Texture
@onready var weapon2_panel = $MarginContainer/Panel/Weapon2
@onready var weapon2_normal = $MarginContainer/Panel/Weapon2/Weapon2/Weapon2_Normal
@onready var weapon2_over = $MarginContainer/Panel/Weapon2/Weapon2/Weapon2_Over
@onready var weapon2_texture = $MarginContainer/Panel/Weapon2/Weapon2/Weapon2_Texture
@onready var weapon3_panel = $MarginContainer/Panel/Weapon3
@onready var weapon3_normal = $MarginContainer/Panel/Weapon3/Weapon3/Weapon3_Normal
@onready var weapon3_over = $MarginContainer/Panel/Weapon3/Weapon3/Weapon3_Over
@onready var weapon3_texture = $MarginContainer/Panel/Weapon3/Weapon3/Weapon3_Texture
@onready var weapon4_panel = $MarginContainer/Panel/Weapon4
@onready var weapon4_normal = $MarginContainer/Panel/Weapon4/Weapon4/Weapon4_Normal
@onready var weapon4_over = $MarginContainer/Panel/Weapon4/Weapon4/Weapon4_Over
@onready var weapon4_texture = $MarginContainer/Panel/Weapon4/Weapon4/Weapon4_Texture
@onready var weapon5_panel = $MarginContainer/Panel/Weapon5
@onready var weapon5_normal = $MarginContainer/Panel/Weapon5/Weapon5/Weapon5_Normal
@onready var weapon5_over = $MarginContainer/Panel/Weapon5/Weapon5/Weapon5_Over
@onready var weapon5_texture = $MarginContainer/Panel/Weapon5/Weapon5/Weapon5_Texture
@onready var accessory1_panel = $MarginContainer/Panel/Accessory1
@onready var accessory1_normal = $MarginContainer/Panel/Accessory1/Accessory1/Accessory1_Normal
@onready var accessory1_over = $MarginContainer/Panel/Accessory1/Accessory1/Accessory1_Over
@onready var accessory2_panel = $MarginContainer/Panel/Accessory2
@onready var accessory2_normal = $MarginContainer/Panel/Accessory2/Accessory2/Accessory2_Normal
@onready var accessory2_over = $MarginContainer/Panel/Accessory2/Accessory2/Accessory2_Over
@onready var accessory3_panel = $MarginContainer/Panel/Accessory3
@onready var accessory3_normal = $MarginContainer/Panel/Accessory3/Accessory3/Accessory3_Normal
@onready var accessory3_over = $MarginContainer/Panel/Accessory3/Accessory3/Accessory3_Over
@onready var accessory4_panel = $MarginContainer/Panel/Accessory4
@onready var accessory4_normal = $MarginContainer/Panel/Accessory4/Accessory4/Accessory4_Normal
@onready var accessory4_over = $MarginContainer/Panel/Accessory4/Accessory4/Accessory4_Over
@onready var hp_potion = $MarginContainer/Panel/HP_Potion/HPPotion/AnimatedSprite2D
@onready var hp_num = $MarginContainer/Panel/HP_Potion/HPPotion/Label
@onready var hp_panel = $MarginContainer/Panel/HP_Potion
@onready var eng_potion = $MarginContainer/Panel/Eng_Potion/EngPotion/AnimatedSprite2D
@onready var eng_num = $MarginContainer/Panel/Eng_Potion/EngPotion/Label
@onready var eng_panel = $MarginContainer/Panel/Eng_Potion
@onready var syncro_panel = $MarginContainer/Panel/Talisman
@onready var syncro_normal = $MarginContainer/Panel/Talisman/Talisman/Talisman_Normal
@onready var syncro_over = $MarginContainer/Panel/Talisman/Talisman/Talisman_Over

@onready var weapon_inven = $MarginContainer/Panel/Weapon_Inven
@onready var weapon_inven_grid = $MarginContainer/Panel/Weapon_Inven/VBoxContainer/ScrollContainer/Equip_Weapon_Inventory
@onready var accessory_inven = $MarginContainer/Panel/Accessory_Inven
@onready var accessory_inven_grid = $MarginContainer/Panel/Accessory_Inven/Equip_Accessory_Inventory
@onready var syncro_inven = $MarginContainer/Panel/Syncro_Inven
@onready var syncro_inven_grid = $MarginContainer/Panel/Syncro_Inven/Equip_Syncro_Inventory

@onready var weapon_apply_normal = $MarginContainer/Panel/Weapon_Inven/Weapon_Apply/Weapon_Apply_Normal
@onready var weapon_apply_over = $MarginContainer/Panel/Weapon_Inven/Weapon_Apply/Weapon_Apply_Over
@onready var weapon_apply_text = $MarginContainer/Panel/Weapon_Inven/Weapon_Apply/Weapon_Apply_Text
@onready var weapon_cancel_normal = $MarginContainer/Panel/Weapon_Inven/Weapon_Cancel/Weapon_Cancel_Normal
@onready var weapon_cancel_over = $MarginContainer/Panel/Weapon_Inven/Weapon_Cancel/Weapon_Cancel_Over
@onready var weapon_cancel_text = $MarginContainer/Panel/Weapon_Inven/Weapon_Cancel/Weapon_Cancel_Text
@onready var weapon_unequip_normal = $MarginContainer/Panel/Weapon_Inven/Weapon_Unequip/Weapon_Unequip_Normal
@onready var weapon_unequip_over = $MarginContainer/Panel/Weapon_Inven/Weapon_Unequip/Weapon_Unequip_Over
@onready var weapon_unequip_text = $MarginContainer/Panel/Weapon_Inven/Weapon_Unequip/Weapon_Unequip_Text
@onready var accessory_apply_normal = $MarginContainer/Panel/Accessory_Inven/Accessory_Apply/Accessory_Apply_Normal
@onready var accessory_apply_over = $MarginContainer/Panel/Accessory_Inven/Accessory_Apply/Accessory_Apply_Over
@onready var accessory_apply_text = $MarginContainer/Panel/Accessory_Inven/Accessory_Apply/Accessory_Apply_Text
@onready var accessory_cancel_normal = $MarginContainer/Panel/Accessory_Inven/Accessory_Cancel/Accessory_Cancel_Normal
@onready var accessory_cancel_over = $MarginContainer/Panel/Accessory_Inven/Accessory_Cancel/Accessory_Cancel_Over
@onready var accessory_cancel_text = $MarginContainer/Panel/Accessory_Inven/Accessory_Cancel/Accessory_Cancel_Text
@onready var syncro_apply_normal = $MarginContainer/Panel/Talisman_Inven/Talisman_Apply/Talisman_Apply_Normal
@onready var syncro_apply_over = $MarginContainer/Panel/Talisman_Inven/Talisman_Apply/Talisman_Apply_Over
@onready var syncro_apply_text = $MarginContainer/Panel/Talisman_Inven/Talisman_Apply/Talisman_Apply_Text
@onready var syncro_cancel_normal = $MarginContainer/Panel/Talisman_Inven/Talisman_Cancel/Talisman_Cancel_Normal
@onready var syncro_cancel_over = $MarginContainer/Panel/Talisman_Inven/Talisman_Cancel/Talisman_Cancel_Over
@onready var syncro_cancel_text = $MarginContainer/Panel/Talisman_Inven/Talisman_Cancel/Talisman_Cancel_Text

@onready var equip_texture = $MarginContainer/Panel/Equip_Desc/Equip_Panel/Equip_Texture
@onready var equip_potion = $MarginContainer/Panel/Equip_Desc/Equip_Panel/AnimatedSprite2D

@onready var middle_weapons = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon
@onready var middle_accessory = $MarginContainer/Panel/Equip_Desc/MarginContainer/Accessory
@onready var middle_potion = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion


@onready var potion_amount_label = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion/MarginContainer/VBoxContainer/HBoxContainer2/Potion_Amount
@onready var potion_value_label = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion/MarginContainer/VBoxContainer/HBoxContainer3/Potion_Value

@onready var move_button = $MarginContainer/Panel/MoveButton

@onready var item_name_text = $MarginContainer/Panel/Weapon_Inven/VBoxContainer/Item_Name

@onready var blocker = $Blocker

var weapon_panel: Array
var selected_panel

var selected_inven = 0

var selected_item_name = ""

var middle_potion_type = ""

var middle_type = ""

var equiped_weapon1 = ""
var equiped_weapon2 = ""
var equiped_weapon3 = ""
var equiped_weapon4 = ""
var equiped_weapon5 = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_set_middle("no")
	_set_right()
	_set_equip()
	#_set_potion()
	blocker.visible = false
	_set_left_item_name(false)
	
	weapon_panel.append_array([weapon1_panel, weapon2_panel, weapon3_panel, weapon4_panel, weapon5_panel])

func _set_right_language():
	var lang_stat = LangData.stat.get(LangData.language)
	
	char_data_text.text = lang_stat.get("data")
	level_text.text = lang_stat.get("level")
	stone_text.text = lang_stat.get("stone")
	hp_text.text = lang_stat.get("hp")
	eng_text.text = lang_stat.get("eng")
	defense_text.text = lang_stat.get("def")
	atk_text.text = lang_stat.get("atk")
	absorb_text.text = lang_stat.get("absorb")
	adapt_text.text = lang_stat.get("adapt")
	luck_text.text = lang_stat.get("luck")
	weight_text.text = lang_stat.get("weight")
	reroll_text.text = lang_stat.get("reroll")
	reduce_rate_text.text = lang_stat.get("reduce rate")
	slow_text.text = lang_stat.get("slow")
	poison_text.text = lang_stat.get("poison")
	burn_text.text = lang_stat.get("burn")
	frost_text.text = lang_stat.get("frost")
	dark_text.text = lang_stat.get("dark")
	confuse_text.text = lang_stat.get("confuse")
	death_text.text = lang_stat.get("death")

func _set_middle_language():
	var lang_stat
	var weapon_lv = Game.player.inventory.weapon[selected_item_name]["lv"]
	var weapon_type = Game.player.inventory.weapon[selected_item_name]["type"]
	var weapon_data = WeaponData.weapons[weapon_type].data[selected_item_name]
	if middle_type == "weapons":
		lang_stat = LangData.weapon_detail.get(LangData.language)
		var lang_stat2 = LangData.weapon_name.get(LangData.language)
		var lang_stat3 = LangData.weapon_skill.get(LangData.language)
		var lang_stat4 = LangData.weapon_type.get(LangData.language)
		var lang_stat5 = LangData.weapon_atk_type.get(LangData.language)
		#var item_stat = ItemData.weapons.get(selected_item_name)
	
		if weapon_lv != 0:
			weapon_name_text.text = lang_stat2.get(selected_item_name) + " +" + weapon_lv
		else:
			weapon_name_text.text = lang_stat2.get(selected_item_name)
		weapon_skill_text.text = str(weapon_data["skill"])
		weapon_type_text.text = str(weapon_type)
		weapon_engcost_text.text = lang_stat.get("eng cost")
		#weapon_atk_type_text.text = lang_stat5.get(item_stat.get("atk type"))
		weapon_weight_text.text = lang_stat.get("weight")
		weapon_atk_text.text = lang_stat.get("atk")
		weapon_scale_text.text = lang_stat.get("scale")
		weapon_critical_text.text = lang_stat.get("cri")
		weapon_special_text.text = lang_stat.get("special")
	elif middle_type == "accessory":
		pass
	else:
		lang_stat = LangData.potion_equip.get(LangData.language)
		if middle_potion_type == "HP":
			potion_name_text.text = lang_stat.get("HP") + " + " + str(Game.player.potion.potion_stat["lv"])
		else:
			potion_name_text.text = lang_stat.get("ENG") + " + " + str(Game.player.potion.potion_stat["lv"])
		potion_amount_text.text = lang_stat.get("amount")
		potion_value_text.text = lang_stat.get("heal")
		
func _set_right():
	var player_stat: Dictionary = Game.player.stat._set_final_all_stat()
	var weight = 0
	for i in Game.player.equipment.weapon:
		if i != null:
			var type = Game.player.inventory.weapon[i]["type"]
			var data = WeaponData.weapons[type].data[i]
			var weapon_weight = data["wgt"]
			weight += weapon_weight

	level_value.text = str(Game.player.level)
	stone_value.text = str(Game.player.soulstone)
	hp_value.text = str(player_stat["hp"])
	eng_value.text = str(player_stat["eng"])
	defense_value.text = str(player_stat["def"])
	sp_value.text = str(player_stat["sp"])
	ms_value.text = str(player_stat["ms"])
	atk_value.text = str(player_stat["atk"])
	absorb_value.text = str(player_stat["absb"])
	adapt_value.text = str(player_stat["adp"])
	luck_value.text = str(player_stat["luk"])
	weight_value.text = str(weight) + " / " + str(player_stat["wgt"])
	reroll_value.text = str(player_stat["reroll"])
	reduce_rate_value.text = "100%"
	slow_value.text = "100"
	poison_value.text = "100"
	burn_value.text = "100"
	frost_value.text = "100"
	dark_value.text = "100"
	confuse_value.text = "100"
	electric_value.text = "100"
	death_value.text = "100"

func _set_middle(type):
	match type:
		"no":
			middle_type = type
			middle_weapons.visible = false
			middle_accessory.visible = false
			middle_potion.visible = false
		"weapons":
			middle_type = type
			middle_weapons.visible = true
			middle_accessory.visible = false
			middle_potion.visible = false
		"accessory":
			middle_type = type
			middle_weapons.visible = false
			middle_accessory.visible = true
			middle_potion.visible = false
		"potion":
			middle_type = type
			middle_weapons.visible = false
			middle_accessory.visible = false
			middle_potion.visible = true

func _set_equip():
	for i in 5:
		var weapon_name = Game.player.equipment.weapon[i]
		if weapon_name != null:
			var weapon_value:Dictionary = Game.player.inventory.weapon[weapon_name]
			match i:
				0: 
					weapon1_texture.texture = WeaponData.weapons[weapon_value["type"]].data[weapon_value["name"]]["texture"]
					weapon1_normal.visible = false
					weapon1_over.visible = false
					equiped_weapon1 = weapon_name
				1: 
					weapon2_texture.texture = WeaponData.weapons[weapon_value["type"]].data[weapon_value["name"]]["texture"]
					weapon2_normal.visible = false
					weapon2_over.visible = false
					equiped_weapon2 = weapon_name
				2: 
					weapon3_texture.texture = WeaponData.weapons[weapon_value["type"]].data[weapon_value["name"]]["texture"]
					weapon3_normal.visible = false
					weapon3_over.visible = false
					equiped_weapon3 = weapon_name
				3: 
					weapon4_texture.texture = WeaponData.weapons[weapon_value["type"]].data[weapon_value["name"]]["texture"]
					weapon4_normal.visible = false
					weapon4_over.visible = false
					equiped_weapon4 = weapon_name
				4: 
					weapon5_texture.texture = WeaponData.weapons[weapon_value["type"]].data[weapon_value["name"]]["texture"]
					weapon5_normal.visible = false
					weapon5_over.visible = false
					equiped_weapon5 = weapon_name
		else:
			match i:
				0: 
					weapon1_texture.texture = null
					weapon1_normal.visible = true
					weapon1_over.visible = false
					equiped_weapon1 = ""
				1: 
					weapon2_texture.texture = null
					weapon2_normal.visible = true
					weapon2_over.visible = false
					equiped_weapon2 = ""
				2: 
					weapon3_texture.texture = null
					weapon3_normal.visible = true
					weapon3_over.visible = false
					equiped_weapon3 = ""
				3: 
					weapon4_texture.texture = null
					weapon4_normal.visible = true
					weapon4_over.visible = false
					equiped_weapon4 = ""
				4: 
					weapon5_texture.texture = null
					weapon5_normal.visible = true
					weapon5_over.visible = false
					equiped_weapon5 = ""

func _set_potion():
	hp_num.text = str(Game.player.potion.potion_stat["hp"])
	eng_num.text = str(Game.player.potion.potion_stat["eng"])
	
	if Game.player.potion.potion_stat["hp"] == 0:
		hp_potion.animation = "Empty"
	else:
		hp_potion.animation = "HP"
	if Game.player.potion.potion_stat["eng"] == 0:
		eng_potion.animation = "Empty"
	else:
		eng_potion.animation = "Energy"

func _on_weapon_1_mouse_entered() -> void:
	if equiped_weapon1 == "":
		weapon1_normal.visible = false
		weapon1_over.visible = true
	
	weapon1_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_weapon_1_mouse_exited() -> void:
	if equiped_weapon1 == "":
		weapon1_normal.visible = true
		weapon1_over.visible = false
	
	if selected_panel == weapon1_panel:
		pass
	else:
		weapon1_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_1_pressed() -> void:
	_move_inven("weapons", 1)
	_reset_potion_panel_style()
	
	if selected_panel == weapon1_panel:
		_reset_equip_panel()
	else:
		for i in weapon_panel.size():
			if i == 0:
				weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#8C734B")
				selected_panel = weapon_panel[i]
			else:
				weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_2_mouse_entered() -> void:
	if equiped_weapon2 == "":
		weapon2_normal.visible = false
		weapon2_over.visible = true
	
	weapon2_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_weapon_2_mouse_exited() -> void:
	if equiped_weapon2 == "":
		weapon2_normal.visible = true
		weapon2_over.visible = false
		
	if selected_panel == weapon2_panel:
		pass
	else:
		weapon2_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_2_pressed() -> void:
	_move_inven("weapons", 2)
	_reset_potion_panel_style()
	
	if selected_panel == weapon2_panel:
		_reset_equip_panel()
	else:
		for i in weapon_panel.size():
			if i == 1:
				weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#8C734B")
				selected_panel = weapon_panel[i]
			else:
				weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_3_mouse_entered() -> void:
	if equiped_weapon3 == "":
		weapon3_normal.visible = false
		weapon3_over.visible = true
	
	weapon3_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_weapon_3_mouse_exited() -> void:
	if equiped_weapon3 == "":
		weapon3_normal.visible = true
		weapon3_over.visible = false
		
	if selected_panel == weapon3_panel:
		pass
	else:
		weapon3_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_3_pressed() -> void:
	_move_inven("weapons", 3)
	_reset_potion_panel_style()
	
	if selected_panel == weapon3_panel:
		_reset_equip_panel()
	else:
		for i in weapon_panel.size():
			if i == 2:
				weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#8C734B")
				selected_panel = weapon_panel[i]
			else:
				weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_4_mouse_entered() -> void:
	if equiped_weapon4 == "":
		weapon4_normal.visible = false
		weapon4_over.visible = true
	
	weapon4_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_weapon_4_mouse_exited() -> void:
	if equiped_weapon4 == "":
		weapon4_normal.visible = true
		weapon4_over.visible = false
		
	if selected_panel == weapon4_panel:
		pass
	else:
		weapon4_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_4_pressed() -> void:
	_move_inven("weapons", 4)
	_reset_potion_panel_style()
	
	if selected_panel == weapon4_panel:
		_reset_equip_panel()
	else:
		for i in weapon_panel.size():
			if i == 3:
				weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#8C734B")
				selected_panel = weapon_panel[i]
			else:
				weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_5_mouse_entered() -> void:
	if equiped_weapon5 == "":
		weapon5_normal.visible = false
		weapon5_over.visible = true
	
	weapon5_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_weapon_5_mouse_exited() -> void:
	if equiped_weapon5 == "":
		weapon5_normal.visible = true
		weapon5_over.visible = false
		
	if selected_panel == weapon5_panel:
		pass
	else:
		weapon5_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_5_pressed() -> void:
	_move_inven("weapons", 5)
	_reset_potion_panel_style()
	
	if selected_panel == weapon5_panel:
		_reset_equip_panel()
	else:
		for i in weapon_panel.size():
			if i == 4:
				weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#8C734B")
				selected_panel = weapon_panel[i]
			else:
				weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_accessory_1_mouse_entered() -> void:
	accessory1_normal.visible = false
	accessory1_over.visible = true
	
	accessory1_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_accessory_1_mouse_exited() -> void:
	accessory1_normal.visible = true
	accessory1_over.visible = false
		
	accessory1_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_accessory_1_pressed() -> void:
	_move_inven("accessory", 1)
	_reset_potion_panel_style()
	
	_set_middle_detail("", "no")


func _on_accessory_2_mouse_entered() -> void:
	accessory2_normal.visible = false
	accessory2_over.visible = true
	
	accessory2_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_accessory_2_mouse_exited() -> void:
	accessory2_normal.visible = true
	accessory2_over.visible = false
		
	accessory2_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_accessory_2_pressed() -> void:
	_move_inven("accessory", 2)
	_reset_potion_panel_style()
	
	_set_middle_detail("", "no")


func _on_accessory_3_mouse_entered() -> void:
	accessory3_normal.visible = false
	accessory3_over.visible = true
	
	accessory3_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_accessory_3_mouse_exited() -> void:
	accessory3_normal.visible = true
	accessory3_over.visible = false
		
	accessory3_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_accessory_3_pressed() -> void:
	_move_inven("accessory", 3)
	_reset_potion_panel_style()
	
	_set_middle_detail("", "no")


func _on_accessory_4_mouse_entered() -> void:
	accessory4_normal.visible = false
	accessory4_over.visible = true
	
	accessory4_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_accessory_4_mouse_exited() -> void:
	accessory4_normal.visible = true
	accessory4_over.visible = false
		
	accessory4_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_accessory_4_pressed() -> void:
	_move_inven("accessory", 4)
	_reset_potion_panel_style()
	
	_set_middle_detail("", "no")


func _on_hp_potion_mouse_entered() -> void:
	hp_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_hp_potion_mouse_exited() -> void:
	if middle_potion_type != "HP":
		hp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")

func _on_hp_potion_pressed() -> void:
	if middle_potion_type != "HP":
		_set_middle_detail("HP", "potion")
		hp_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")
		eng_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	else:
		_set_middle_detail("HP", "no")
		hp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_eng_potion_mouse_entered() -> void:
	eng_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_eng_potion_mouse_exited() -> void:
	if middle_potion_type != "ENG":
		eng_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	
func _on_eng_potion_pressed() -> void:
	if middle_potion_type != "ENG":
		_set_middle_detail("ENG", "potion")
		eng_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")
		hp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	else:
		_set_middle_detail("ENG", "no")
		eng_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_syncro_mouse_entered() -> void:
	syncro_normal.visible = false
	syncro_over.visible = true
	
	syncro_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_syncro_mouse_exited() -> void:
	syncro_normal.visible = true
	syncro_over.visible = false
		
	syncro_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_syncro_pressed() -> void:
	_move_inven("syncro", 3)

func _reset_potion_panel_style():
	hp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	eng_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	

func _reset_equip_panel():
	selected_panel = null
	_set_middle_detail("", "no")
	for i in weapon_panel.size():
		weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#2b2b2f")

func _move_inven(type, num):
	#if FrontGlobal.play:
		#if type == "weapons":
			#selected_item_name  = FrontGlobal.equip_weapon_id[num-1]
			#if selected_item_name == null:
				#_set_middle_detail("", "no")
			#else:
				#_set_middle_detail(FrontGlobal.equip_weapon_id[num-1], type)
		#return

	selected_inven = num
	var tween = create_tween()
	if type == "close":
		_set_middle_detail("", "no")
		move_button.visible = false
		blocker.visible = true
		if weapon_inven.position.x > -29:
			tween.tween_property(weapon_inven, "position:x", -728, 0.2)
		elif accessory_inven.position.x > -29:
			tween.tween_property(accessory_inven, "position:x", -728, 0.2)
		elif syncro_inven.position.x > -29:
			tween.tween_property(syncro_inven, "position:x", -728, 0.2)
		weapon_inven_grid._close()
		_reset_equip_panel()
	elif type == "weapons":
		move_button.visible = true
		blocker.visible = true
		tween.tween_property(weapon_inven, "position:x", -28, 0.2)
		weapon_inven_grid._reset_inven()
		weapon_inven_grid._set_equiped_item(equiped_weapon1, equiped_weapon2, equiped_weapon3, equiped_weapon4, equiped_weapon5, num)
	elif type == "accessory":
		move_button.visible = true
		blocker.visible = true
		tween.tween_property(accessory_inven, "position:x", -28, 0.2)
	elif type == "syncro":
		move_button.visible = true
		blocker.visible = true
		tween.tween_property(syncro_inven, "position:x", -28, 0.2)
	await tween.finished
	blocker.visible = false


func _on_weapon_apply_mouse_entered() -> void:
	weapon_apply_normal.visible = false
	weapon_apply_over.visible = true
	weapon_apply_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_weapon_apply_mouse_exited() -> void:
	weapon_apply_normal.visible = true
	weapon_apply_over.visible = false
	weapon_apply_text.add_theme_color_override("font_color", Color.WHITE)


func _on_weapon_apply_pressed() -> void:
	var index = Game.player.equipment.weapon.find(selected_item_name)
	match selected_inven:
		1:
			if equiped_weapon1 == selected_item_name:
				return
			
			Game.player._equip_item(selected_item_name, "weapon", 1)
			
			if index != -1:
				Game.player._equip_item(equiped_weapon1, "weapon", index+1)
		2:
			if equiped_weapon2 == selected_item_name:
				return
			
			Game.player._equip_item(selected_item_name, "weapon", 2)
			
			if index != -1:
				Game.player._equip_item(equiped_weapon2, "weapon", index+1)
		3:
			if equiped_weapon3 == selected_item_name:
				return
			
			Game.player._equip_item(selected_item_name, "weapon", 3)
			
			if index != -1:
				Game.player._equip_item(equiped_weapon3, "weapon", index+1)
		4:
			if equiped_weapon4 == selected_item_name:
				return
			
			Game.player._equip_item(selected_item_name, "weapon", 4)
			
			if index != -1:
				Game.player._equip_item(equiped_weapon4, "weapon", index+1)
		5:
			if equiped_weapon5 == selected_item_name:
				return
			
			Game.player._equip_item(selected_item_name, "weapon", 5)
			
			if index != -1:
				Game.player._equip_item(equiped_weapon5, "weapon", index+1)
	
	_move_inven("close", 0)
	#FrontGlobal._snapshot_equipment()
	#FrontGlobal._get_equip_item_id()
	_set_equip()
	#_equip_after()
	
	


func _on_weapon_cancel_mouse_entered() -> void:
	weapon_cancel_normal.visible = false
	weapon_cancel_over.visible = true
	weapon_cancel_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_weapon_cancel_mouse_exited() -> void:
	weapon_cancel_normal.visible = true
	weapon_cancel_over.visible = false
	weapon_cancel_text.add_theme_color_override("font_color", Color.WHITE)


func _on_weapon_cancel_pressed() -> void:
	_move_inven("close", 0)


func _on_weapon_unequip_mouse_entered() -> void:
	weapon_unequip_normal.visible = false
	weapon_unequip_over.visible = true
	weapon_unequip_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_weapon_unequip_mouse_exited() -> void:
	weapon_unequip_normal.visible = true
	weapon_unequip_over.visible = false
	weapon_unequip_text.add_theme_color_override("font_color", Color.WHITE)


func _on_weapon_unequip_pressed() -> void:
	match selected_inven:
		1: Game.player._equip_item("", "weapon", 1)
		2: Game.player._equip_item("", "weapon", 2)
		3: Game.player._equip_item("", "weapon", 3)
		4: Game.player._equip_item("", "weapon", 4)
		5: Game.player._equip_item("", "weapon", 5)
	
	_move_inven("close", 0)
	_set_equip()
	#_equip_after()

func _equip_after():
	var sell = get_parent().get_node("Store")
	sell.store_player._set_initial()

func _on_accessory_apply_mouse_entered() -> void:
	accessory_apply_normal.visible = false
	accessory_apply_over.visible = true
	accessory_apply_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_accessory_apply_mouse_exited() -> void:
	accessory_apply_normal.visible = true
	accessory_apply_over.visible = false
	accessory_apply_text.add_theme_color_override("font_color", Color.WHITE)


func _on_accessory_apply_pressed() -> void:
	pass # Replace with function body.


func _on_accessory_cancel_mouse_entered() -> void:
	accessory_cancel_normal.visible = false
	accessory_cancel_over.visible = true
	accessory_cancel_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_accessory_cancel_mouse_exited() -> void:
	accessory_cancel_normal.visible = true
	accessory_cancel_over.visible = false
	accessory_cancel_text.add_theme_color_override("font_color", Color.WHITE)


func _on_accessory_cancel_pressed() -> void:
	_move_inven("close", 0)


func _on_syncro_apply_mouse_entered() -> void:
	syncro_apply_normal.visible = false
	syncro_apply_over.visible = true
	syncro_apply_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_syncro_apply_mouse_exited() -> void:
	syncro_apply_normal.visible = true
	syncro_apply_over.visible = false
	syncro_apply_text.add_theme_color_override("font_color", Color.WHITE)


func _on_syncro_apply_pressed() -> void:
	pass # Replace with function body.


func _on_syncro_cancel_mouse_entered() -> void:
	syncro_cancel_normal.visible = false
	syncro_cancel_over.visible = true
	syncro_cancel_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_syncro_cancel_mouse_exited() -> void:
	syncro_cancel_normal.visible = true
	syncro_cancel_over.visible = false
	syncro_cancel_text.add_theme_color_override("font_color", Color.WHITE)


func _on_syncro_cancel_pressed() -> void:
	_move_inven("close", 0)


func _on_move_button_pressed() -> void:
	_move_inven("close", 0)

func _bg_off():
	_move_inven("close", 0)

func _set_middle_detail(item_name, item_type):
	_set_middle(item_type)
	if item_type == "no":
		middle_potion_type = ""
		equip_texture.visible = false
		equip_potion.visible = false
		_set_left_item_name(false)
		return
		
	if item_type == "potion":
		middle_potion_type = item_name
		_set_middle_language()
		match item_name:
			"HP":
				equip_texture.visible = false
				equip_potion.visible = true
				equip_potion.animation = "HP"
			"ENG":
				equip_texture.visible = false
				equip_potion.visible = true
				equip_potion.animation = "ENG"
	else:
		equip_texture.visible = true
		equip_potion.visible = false
		var type = Game.player.inventory.weapon[item_name]["type"]
		var data = WeaponData.weapons[type].data[item_name]
		equip_texture.texture = data["texture"]
		if item_type == "weapons":
			_set_middle_language()
			_set_middle_weapon_detail(item_name)
			_set_left_item_name(true)
		elif item_type == "accessory":
			pass

func _set_middle_weapon_detail(item_name):
	var type = Game.player.inventory.weapon[item_name]["type"]
	var data = WeaponData.weapons[type].data[item_name]
	weapon_eng_cost_value.text = str(data["skill_eng"])
	weapon_weight_value.text = str(data["wgt"])
	weapon_atk_value.text = str(data["atk"])
	weapon_scale_value.text = str(data["scale"])
	weapon_critical_value.text = str(int(data["cri"] * 100))

func _set_left_item_name(selected):
	var lang_stat = LangData.weapon_name.get(LangData.language)
	if selected:
		if lang_stat.get(selected_item_name) == null:
			item_name_text.text = "테스트 용 아이템"
		else:
			item_name_text.text = lang_stat.get(selected_item_name)
	else:
		item_name_text.text = ""

func _close_equip():
	_move_inven("close", 0)
	_reset_potion_panel_style()


func _on_weapon_gui_input(event: InputEvent, extra_arg_0: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			selected_inven = extra_arg_0
			_on_weapon_unequip_pressed()
