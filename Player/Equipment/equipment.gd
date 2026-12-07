extends CanvasLayer

@onready var weapon_name_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/Weapon_Name
@onready var weapon_skill_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer/Skill_Text
@onready var weapon_type_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer/Weapon_Type
@onready var weapon_mpcost_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer2/MP_Cost_Text
@onready var weapon_atk_type_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer2/Weapon_Atk_Type
@onready var weapon_weight_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer3/Weight_Text
@onready var weapon_atk_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/ATK
@onready var weapon_physical_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer/Physical_Text
@onready var weapon_pscaling_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer/PScaling_Text
@onready var weapon_magic_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer2/Magic_Text
@onready var weapon_mscaling_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer2/MScaling_Text
@onready var weapon_critical_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer3/Critical_Text
@onready var weapon_special_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/Special

@onready var weapon_patk_value = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer/Physical_Value
@onready var weapon_pscaling_value = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer/PScaling_Value
@onready var weapon_weight_value = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer3/Label
@onready var weapon_critical_value = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer2/VBoxContainer/HBoxContainer3/Label

@onready var char_data_text = $MarginContainer/Panel/Character_Data
@onready var level_text = $MarginContainer/Panel/Player_Desc/Level/Label
@onready var soul_text = $MarginContainer/Panel/Player_Desc/Soul/Label
@onready var hp_text = $MarginContainer/Panel/Player_Desc/HP/Label
@onready var mp_text = $MarginContainer/Panel/Player_Desc/MP/Label
@onready var defense_text = $MarginContainer/Panel/Player_Desc/Defense/Label
@onready var patk_text = $MarginContainer/Panel/Player_Desc/PATK/Label
@onready var matk_text = $MarginContainer/Panel/Player_Desc/MATK/Label
@onready var absorb_text = $MarginContainer/Panel/Player_Desc/Aborb/Label
@onready var mastery_text = $MarginContainer/Panel/Player_Desc/Mastery/Label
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
@onready var death_text = $MarginContainer/Panel/Player_Desc/Death/Label
#@onready var load_level_text = $MarginContainer/Panel/Player_Desc/Load_Level/Label2

@onready var level_value = $MarginContainer/Panel/Player_Desc/Level/Label2
@onready var soul_value = $MarginContainer/Panel/Player_Desc/Soul/Label2
@onready var hp_value = $MarginContainer/Panel/Player_Desc/HP/Label2
@onready var mp_value = $MarginContainer/Panel/Player_Desc/MP/Label2
@onready var defense_value = $MarginContainer/Panel/Player_Desc/Defense/Label2
@onready var patk_value = $MarginContainer/Panel/Player_Desc/PATK/Label2
@onready var matk_value = $MarginContainer/Panel/Player_Desc/MATK/Label2
@onready var absorb_value = $MarginContainer/Panel/Player_Desc/Aborb/Label2
@onready var mastery_value = $MarginContainer/Panel/Player_Desc/Mastery/Label2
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
@onready var hp_amount = $MarginContainer/Panel/HP_Potion/HPPotion/Label
@onready var hp_panel = $MarginContainer/Panel/HP_Potion
@onready var mp_potion = $MarginContainer/Panel/MP_Potion/MPPotion/AnimatedSprite2D
@onready var mp_amount = $MarginContainer/Panel/MP_Potion/MPPotion/Label
@onready var mp_panel = $MarginContainer/Panel/MP_Potion
@onready var talisman_panel = $MarginContainer/Panel/Talisman
@onready var talisman_normal = $MarginContainer/Panel/Talisman/Talisman/Talisman_Normal
@onready var talisman_over = $MarginContainer/Panel/Talisman/Talisman/Talisman_Over

@onready var weapon_inven = $MarginContainer/Panel/Weapon_Inven
@onready var weapon_inven_grid = $MarginContainer/Panel/Weapon_Inven/VBoxContainer/ScrollContainer/Equip_Weapon_Inventory
@onready var accessory_inven = $MarginContainer/Panel/Accessory_Inven
@onready var accessory_inven_grid = $MarginContainer/Panel/Accessory_Inven/Equip_Accessory_Inventory
@onready var talisman_inven = $MarginContainer/Panel/Talisman_Inven
@onready var talisman_inven_grid = $MarginContainer/Panel/Talisman_Inven/Equip_Talisman_Inventory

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
@onready var talisman_apply_normal = $MarginContainer/Panel/Talisman_Inven/Talisman_Apply/Talisman_Apply_Normal
@onready var talisman_apply_over = $MarginContainer/Panel/Talisman_Inven/Talisman_Apply/Talisman_Apply_Over
@onready var talisman_apply_text = $MarginContainer/Panel/Talisman_Inven/Talisman_Apply/Talisman_Apply_Text
@onready var talisman_cancel_normal = $MarginContainer/Panel/Talisman_Inven/Talisman_Cancel/Talisman_Cancel_Normal
@onready var talisman_cancel_over = $MarginContainer/Panel/Talisman_Inven/Talisman_Cancel/Talisman_Cancel_Over
@onready var talisman_cancel_text = $MarginContainer/Panel/Talisman_Inven/Talisman_Cancel/Talisman_Cancel_Text

@onready var equip_texture = $MarginContainer/Panel/Equip_Desc/Equip_Panel/Equip_Texture
@onready var equip_potion = $MarginContainer/Panel/Equip_Desc/Equip_Panel/AnimatedSprite2D

@onready var middle_weapons = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon
@onready var middle_accessories = $MarginContainer/Panel/Equip_Desc/MarginContainer/Accessory
@onready var middle_potion = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion

@onready var weapon_name_label = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/Weapon_Name
@onready var weapon_type_label = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer/Weapon_Type
@onready var weapon_atk_type_label = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon/MarginContainer/VBoxContainer/HBoxContainer2/Weapon_Atk_Type


@onready var potion_amount_label = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion/MarginContainer/VBoxContainer/HBoxContainer2/Potion_Amount
@onready var potion_value_label = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion/MarginContainer/VBoxContainer/HBoxContainer3/Potion_Value

@onready var move_button = $MarginContainer/Panel/MoveButton

@onready var item_name_text = $MarginContainer/Panel/Weapon_Inven/VBoxContainer/Item_Name

@onready var blocker = $Blocker

var weapon_panel: Array
var selected_panel

var selected_inven = 0

var selected_entry_id = ""
var selected_item_id = ""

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
	_set_potion()
	blocker.visible = false
	_set_left_item_name(false)
	
	weapon_panel.append_array([weapon1_panel, weapon2_panel, weapon3_panel, weapon4_panel, weapon5_panel])

func _set_right_language():
	var lang_stat = LangData.stat.get(LangData.language)
	#var lang_stat2 = LangData.load_level.get(LangData.language)
	
	char_data_text.text = lang_stat.get("data")
	level_text.text = lang_stat.get("level")
	soul_text.text = lang_stat.get("soul")
	hp_text.text = lang_stat.get("hp")
	mp_text.text = lang_stat.get("mp")
	defense_text.text = lang_stat.get("def")
	patk_text.text = lang_stat.get("patk")
	matk_text.text = lang_stat.get("matk")
	absorb_text.text = lang_stat.get("absorb")
	mastery_text.text = lang_stat.get("mastery")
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
	#load_level_text.text = "(" + lang_stat2.get("overloaded") + ")"
	#load_level_text.text =  "(" + "겁나 무거움" + ")"

func _set_middle_language():
	var lang_stat
	if middle_type == "weapons":
		var up_val = ""
		lang_stat = LangData.weapon_detail.get(LangData.language)
		var lang_stat2 = LangData.weapon_name.get(LangData.language)
		var lang_stat3 = LangData.weapon_skill.get(LangData.language)
		var lang_stat4 = LangData.weapon_type.get(LangData.language)
		var lang_stat5 = LangData.weapon_atk_type.get(LangData.language)
		var item_stat = ItemData.weapons.get(selected_item_id)
		
		for i in FrontGlobal.inventory_resource["items"][middle_type]:
			if i["item_id"] == selected_item_id:
				up_val = str(int(i["upgrade"]["level"]))
		if up_val != "0":
			weapon_name_text.text = lang_stat2.get(item_stat.get("name")) + " +" + up_val
		else:
			weapon_name_text.text = lang_stat2.get(item_stat.get("name"))
		weapon_skill_text.text = lang_stat3.get(item_stat.get("skill"))
		weapon_type_text.text = lang_stat4.get(item_stat.get("type"))
		weapon_mpcost_text.text = lang_stat.get("mp cost")
		weapon_atk_type_text.text = lang_stat5.get(item_stat.get("atk type"))
		weapon_weight_text.text = lang_stat.get("weight")
		weapon_atk_text.text = lang_stat.get("atk")
		weapon_physical_text.text = lang_stat.get("physical")
		weapon_pscaling_text.text = lang_stat.get("physical scaling")
		weapon_magic_text.text = lang_stat.get("magic")
		weapon_mscaling_text.text = lang_stat.get("magic scaling")
		weapon_critical_text.text = lang_stat.get("critical")
		weapon_special_text.text = lang_stat.get("special")
	elif middle_type == "accessories":
		pass
	else:
		lang_stat = LangData.potion_equip.get(LangData.language)
		if middle_potion_type == "HP":
			potion_name_text.text = lang_stat.get("HP") + " + " + str(FrontGlobal.potion_upgrade)
		else:
			potion_name_text.text = lang_stat.get("MP") + " + " + str(FrontGlobal.potion_upgrade)
		potion_amount_text.text = lang_stat.get("amount")
		potion_value_text.text = lang_stat.get("heal")
		
func _set_right():
	#var lang_stat2 = LangData.load_level.get(LangData.language)
	var weight = 0
	for i in FrontGlobal.equip_weapon_id:
		if i != null:
			var a = Api.weapon.get_weapon_resource(i)
			var resource = a.get("resource", {})
			var weapon_weight = resource.get("weight", 0.0)
			weight += weapon_weight
			#print("weight", weight)
			#print("weapon_weight", weapon_weight)

	level_value.text = str(FrontGlobal.level)
	soul_value.text = str(FrontGlobal.soul)
	hp_value.text = str(float(FrontGlobal.player_stats.get(&"max_hp", 0.0)))
	mp_value.text = str(float(FrontGlobal.player_stats.get(&"max_mp", 0.0)))
	defense_value.text = str(float(FrontGlobal.player_stats.get(&"defense", 0.0)))
	patk_value.text = str(float(FrontGlobal.player_stats.get(&"physical_attack", 0.0)))
	matk_value.text = str(float(FrontGlobal.player_stats.get(&"magic_attack", 0.0)))
	absorb_value.text = str(float(FrontGlobal.player_stats.get(&"absorption", 0.0)))
	mastery_value.text = str(float(FrontGlobal.player_stats.get(&"mastery", 0.0)))
	luck_value.text = str(float(FrontGlobal.player_stats.get(&"luck", 0.0)))
	weight_value.text = str(weight) + "/" + str(float(FrontGlobal.player_stats.get(&"weight", 0.0)))
	reroll_value.text = str(Api.choice.get_stage_reroll_preview()["estimated_total"])
	reduce_rate_value.text = "100%"
	slow_value.text = "100"
	poison_value.text = "100"
	burn_value.text = "100"
	frost_value.text = "100"
	dark_value.text = "100"
	confuse_value.text = "100"
	death_value.text = "100"
	#load_level_text.text = "(" + lang_stat2.get("overloaded") + ")"

func _set_middle(type):
	match type:
		"no":
			middle_type = type
			middle_weapons.visible = false
			middle_accessories.visible = false
			middle_potion.visible = false
		"weapons":
			middle_type = type
			middle_weapons.visible = true
			middle_accessories.visible = false
			middle_potion.visible = false
		"accessories":
			middle_type = type
			middle_weapons.visible = false
			middle_accessories.visible = true
			middle_potion.visible = false
		"potion":
			middle_type = type
			middle_weapons.visible = false
			middle_accessories.visible = false
			middle_potion.visible = true

func _set_equip():
	for i in range(FrontGlobal.equip_weapon_resource.size()):
		var value = FrontGlobal.equip_weapon_resource[i]
		var item_id
		#print(value)
		if value != null:
			item_id = FrontGlobal.equip_weapon_id[i]
			match i:
				0: 
					weapon1_texture.texture = FrontGlobal._set_item_texture(item_id)
					weapon1_normal.visible = false
					weapon1_over.visible = false
					equiped_weapon1 = value
				1: 
					weapon2_texture.texture = FrontGlobal._set_item_texture(item_id)
					weapon2_normal.visible = false
					weapon2_over.visible = false
					equiped_weapon2 = value
				2: 
					weapon3_texture.texture = FrontGlobal._set_item_texture(item_id)
					weapon3_normal.visible = false
					weapon3_over.visible = false
					equiped_weapon3 = value
				3: 
					weapon4_texture.texture = FrontGlobal._set_item_texture(item_id)
					weapon4_normal.visible = false
					weapon4_over.visible = false
					equiped_weapon4 = value
				4: 
					weapon5_texture.texture = FrontGlobal._set_item_texture(item_id)
					weapon5_normal.visible = false
					weapon5_over.visible = false
					equiped_weapon5 = value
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

#func _create_equipment():
	#if saved:
		#return
	#
	#var create_equipment = Api.data.create_equipment_set(FrontGlobal.equipment_id, "")
	#var equipment_resource: Dictionary = create_equipment.get("resource", {}) if create_equipment.get("resource", {}) is Dictionary else {}
	#Api.data.save_equipment_set(equipment_resource)
	#_load_equipment()
#
#func _load_equipment():
	#var load_result: Dictionary = Api.data.load_equipment_set(FrontGlobal.equipment_id)
	#var equipment_resource: Dictionary = load_result.get("resource", {}) if load_result.get("resource", {}) is Dictionary else {}
	#Api.equipment.apply_equipment_set(equipment_resource)
	#if load_result.get("reason") == "SUCCESS":
		#saved = true

func _set_potion():
	FrontGlobal._snapshot_potion()
	hp_amount.text = str(FrontGlobal.hp_potion_amount)
	mp_amount.text = str(FrontGlobal.mp_potion_amount)
	
	if FrontGlobal.hp_potion_amount == 0:
		hp_potion.animation = "Empty"
	else:
		hp_potion.animation = "HP"
	if FrontGlobal.mp_potion_amount == 0:
		mp_potion.animation = "Empty"
	else:
		mp_potion.animation = "MP"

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
		FrontGlobal._snapshot_potion()
		_set_middle_detail("HP", "potion")
		hp_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")
		mp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	else:
		_set_middle_detail("HP", "no")
		hp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_mp_potion_mouse_entered() -> void:
	mp_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_mp_potion_mouse_exited() -> void:
	if middle_potion_type != "MP":
		mp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	
func _on_mp_potion_pressed() -> void:
	if middle_potion_type != "MP":
		FrontGlobal._snapshot_potion()
		_set_middle_detail("MP", "potion")
		mp_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")
		hp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	else:
		_set_middle_detail("MP", "no")
		mp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_talisman_mouse_entered() -> void:
	talisman_normal.visible = false
	talisman_over.visible = true
	
	talisman_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_talisman_mouse_exited() -> void:
	talisman_normal.visible = true
	talisman_over.visible = false
		
	talisman_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_talisman_pressed() -> void:
	_move_inven("talisman", 3)

func _reset_potion_panel_style():
	hp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	mp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	

func _reset_equip_panel():
	selected_panel = null
	_set_middle_detail("", "no")
	for i in weapon_panel.size():
		weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#2b2b2f")

func _move_inven(type, num):
	if FrontGlobal.play:
		if type == "weapons":
			selected_item_id  = FrontGlobal.equip_weapon_id[num-1]
			if selected_item_id == null:
				_set_middle_detail("", "no")
			else:
				_set_middle_detail(FrontGlobal.equip_weapon_id[num-1], type)
		return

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
		elif talisman_inven.position.x > -29:
			tween.tween_property(talisman_inven, "position:x", -728, 0.2)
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
	elif type == "talisman":
		move_button.visible = true
		blocker.visible = true
		tween.tween_property(talisman_inven, "position:x", -28, 0.2)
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
	match selected_inven:
		1:
			if equiped_weapon1 == "":
				Api.equipment.equip_item_to_slot(selected_entry_id, "weapon", selected_inven-1, FrontGlobal.player_id)
			else:
				if equiped_weapon1 == selected_entry_id:
					return
				else:
					Api.equipment.replace_item(selected_entry_id, "weapon", selected_inven-1, FrontGlobal.player_id)
		2:
			if equiped_weapon2 == "":
				Api.equipment.equip_item_to_slot(selected_entry_id, "weapon", selected_inven-1, FrontGlobal.player_id)
			else:
				Api.equipment.replace_item(selected_entry_id, "weapon", selected_inven-1, FrontGlobal.player_id)
		3:
			if equiped_weapon3 == "":
				Api.equipment.equip_item_to_slot(selected_entry_id, "weapon", selected_inven-1, FrontGlobal.player_id)
			else:
				Api.equipment.replace_item(selected_entry_id, "weapon", selected_inven-1, FrontGlobal.player_id)
		4:
			if equiped_weapon4 == "":
				Api.equipment.equip_item_to_slot(selected_entry_id, "weapon", selected_inven-1, FrontGlobal.player_id)
			else:
				Api.equipment.replace_item(selected_entry_id, "weapon", selected_inven-1, FrontGlobal.player_id)
		5:
			if equiped_weapon5 == "":
				Api.equipment.equip_item_to_slot(selected_entry_id, "weapon", selected_inven-1, FrontGlobal.player_id)
			else:
				if equiped_weapon5 == selected_entry_id:
					return
				else:
					Api.equipment.replace_item(selected_entry_id, "weapon", selected_inven-1, FrontGlobal.player_id)
	
	_move_inven("close", 0)
	FrontGlobal._snapshot_equipment()
	FrontGlobal._get_equip_item_id()
	_set_equip()
	_equip_after()
	
	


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
	var result
	match selected_inven:
		1: result = Api.equipment.unequip_slot("weapon", 0, FrontGlobal.player_id)
		2: result = Api.equipment.unequip_slot("weapon", 1, FrontGlobal.player_id)
		3: result = Api.equipment.unequip_slot("weapon", 2, FrontGlobal.player_id)
		4: result = Api.equipment.unequip_slot("weapon", 3, FrontGlobal.player_id)
		5: result = Api.equipment.unequip_slot("weapon", 4, FrontGlobal.player_id)
	
	if result.get("ok"):
		_move_inven("close", 0)
		FrontGlobal._snapshot_equipment()
		FrontGlobal._get_equip_item_id()
		_set_equip()
		_equip_after()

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


func _on_talisman_apply_mouse_entered() -> void:
	talisman_apply_normal.visible = false
	talisman_apply_over.visible = true
	talisman_apply_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_talisman_apply_mouse_exited() -> void:
	talisman_apply_normal.visible = true
	talisman_apply_over.visible = false
	talisman_apply_text.add_theme_color_override("font_color", Color.WHITE)


func _on_talisman_apply_pressed() -> void:
	pass # Replace with function body.


func _on_talisman_cancel_mouse_entered() -> void:
	talisman_cancel_normal.visible = false
	talisman_cancel_over.visible = true
	talisman_cancel_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_talisman_cancel_mouse_exited() -> void:
	talisman_cancel_normal.visible = true
	talisman_cancel_over.visible = false
	talisman_cancel_text.add_theme_color_override("font_color", Color.WHITE)


func _on_talisman_cancel_pressed() -> void:
	_move_inven("close", 0)


func _on_move_button_pressed() -> void:
	_move_inven("close", 0)

func _bg_off():
	_move_inven("close", 0)

func _set_middle_detail(item_id, item_type):
	_set_middle(item_type)
	if item_type == "no":
		middle_potion_type = ""
		equip_texture.visible = false
		equip_potion.visible = false
		_set_left_item_name(false)
		return
		
	if item_type == "potion":
		middle_potion_type = item_id
		_set_middle_language()
		match item_id:
			"HP":
				equip_texture.visible = false
				equip_potion.visible = true
				equip_potion.animation = "HP"
				potion_amount_label.text = str(FrontGlobal.hp_potion_amount)
				potion_value_label.text = str(FrontGlobal.hp_potion_value)
			"MP":
				equip_texture.visible = false
				equip_potion.visible = true
				equip_potion.animation = "MP"
				potion_amount_label.text = str(FrontGlobal.mp_potion_amount)
				potion_value_label.text = str(FrontGlobal.mp_potion_value)
	else:
		equip_texture.visible = true
		equip_potion.visible = false
		equip_texture.texture = FrontGlobal._set_item_texture(item_id)
		if item_type == "weapons":
			_set_middle_language()
			_set_middle_weapon_detail(item_id)
			_set_left_item_name(true)
		elif item_type == "accessories":
			pass

func _set_middle_weapon_detail(item_id):
	var load_result = Api.weapon.get_weapon_resource(item_id)
	var weapon_resource: Dictionary = load_result.get("resource", {}) if load_result.get("resource", {}) is Dictionary else {}
	var data = weapon_resource.get("attack", {}) if weapon_resource.get("attack", {}) is Dictionary else {}
	
	weapon_patk_value.text = str(data["weapon_attack"])
	weapon_pscaling_value.text = str(data["grade_percent"])
	weapon_weight_value.text = str(weapon_resource["weight"])
	weapon_critical_value.text = str(int(data["critical_rate"] * 100))

func _set_left_item_name(selected):
	var lang_stat = LangData.weapon_name.get(LangData.language)
	if selected:
		if lang_stat.get(selected_item_id) == null:
			item_name_text.text = "테스트 용 아이템"
		else:
			item_name_text.text = lang_stat.get(selected_item_id)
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
