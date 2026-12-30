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

@onready var accessory_name_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Accessory/Accessory_Name
@onready var accessory_desc_text = $MarginContainer/Panel/Equip_Desc/MarginContainer/Accessory/MarginContainer2/Description
@onready var accessory_wgt_text =$MarginContainer/Panel/Equip_Desc/MarginContainer/Accessory/MarginContainer/HBoxContainer2/Weight_Text
 
@onready var accessory_wgt_value = $MarginContainer/Panel/Equip_Desc/MarginContainer/Accessory/MarginContainer/HBoxContainer2/Weight_Value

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
@onready var accessory1_texture = $MarginContainer/Panel/Accessory1/Accessory1/Accessory1_Texture
@onready var accessory2_panel = $MarginContainer/Panel/Accessory2
@onready var accessory2_normal = $MarginContainer/Panel/Accessory2/Accessory2/Accessory2_Normal
@onready var accessory2_over = $MarginContainer/Panel/Accessory2/Accessory2/Accessory2_Over
@onready var accessory2_texture = $MarginContainer/Panel/Accessory2/Accessory2/Accessory2_Texture
@onready var accessory3_panel = $MarginContainer/Panel/Accessory3
@onready var accessory3_normal = $MarginContainer/Panel/Accessory3/Accessory3/Accessory3_Normal
@onready var accessory3_over = $MarginContainer/Panel/Accessory3/Accessory3/Accessory3_Over
@onready var accessory3_texture = $MarginContainer/Panel/Accessory3/Accessory3/Accessory3_Texture
@onready var accessory4_panel = $MarginContainer/Panel/Accessory4
@onready var accessory4_normal = $MarginContainer/Panel/Accessory4/Accessory4/Accessory4_Normal
@onready var accessory4_over = $MarginContainer/Panel/Accessory4/Accessory4/Accessory4_Over
@onready var accessory4_texture = $MarginContainer/Panel/Accessory4/Accessory4/Accessory4_Texture
@onready var hp_potion = $MarginContainer/Panel/HP_Potion/HPPotion/AnimatedSprite2D
@onready var hp_num = $MarginContainer/Panel/HP_Potion/HPPotion/Label
@onready var hp_panel = $MarginContainer/Panel/HP_Potion
@onready var eng_potion = $MarginContainer/Panel/Eng_Potion/EngPotion/AnimatedSprite2D
@onready var eng_num = $MarginContainer/Panel/Eng_Potion/EngPotion/Label
@onready var eng_panel = $MarginContainer/Panel/Eng_Potion
@onready var synchro_panel = $MarginContainer/Panel/Synchro
@onready var synchro_texture = $MarginContainer/Panel/Synchro/Synchro/Synchro_Texture

@onready var weapon_inven = $MarginContainer/Panel/Weapon_Inven
@onready var weapon_inven_grid = $MarginContainer/Panel/Weapon_Inven/VBoxContainer/ScrollContainer/Equip_Weapon_Inventory
@onready var accessory_inven = $MarginContainer/Panel/Accessory_Inven
@onready var accessory_inven_grid = $MarginContainer/Panel/Accessory_Inven/VBoxContainer/ScrollContainer/Equip_Accessory_Inventory
@onready var synchro_inven = $MarginContainer/Panel/Synchro_Inven
@onready var synchro_inven_grid = $MarginContainer/Panel/Synchro_Inven/VBoxContainer/ScrollContainer/Equip_Synchro_Inventory
@onready var synchro_show_back = $MarginContainer/Panel/Synchro_Inven/Synchro_Show_Back
@onready var synchro_0_button = $MarginContainer/Panel/Synchro_Inven/HBoxContainer/Synchro_0
@onready var synchro_50_button = $MarginContainer/Panel/Synchro_Inven/HBoxContainer/Synchro_50
@onready var synchro_100_button = $MarginContainer/Panel/Synchro_Inven/HBoxContainer/Synchro_100

@onready var synchro_ani = $MarginContainer/Panel/Synchro_Inven/Synchro_Animation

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
@onready var accessory_unequip_normal = $MarginContainer/Panel/Accessory_Inven/Accessory_Unequip/Accessory_Unequip_Normal
@onready var accessory_unequip_over = $MarginContainer/Panel/Accessory_Inven/Accessory_Unequip/Accessory_Unequip_Over
@onready var accessory_unequip_text = $MarginContainer/Panel/Accessory_Inven/Accessory_Unequip/Accessory_Unequip_Text
@onready var synchro_apply_normal = $MarginContainer/Panel/Synchro_Inven/Synchro_Apply/Synchro_Apply_Normal
@onready var synchro_apply_over = $MarginContainer/Panel/Synchro_Inven/Synchro_Apply/Synchro_Apply_Over
@onready var synchro_apply_text = $MarginContainer/Panel/Synchro_Inven/Synchro_Apply/Synchro_Apply_Text
@onready var synchro_cancel_normal = $MarginContainer/Panel/Synchro_Inven/Synchro_Cancel/Synchro_Cancel_Normal
@onready var synchro_cancel_over = $MarginContainer/Panel/Synchro_Inven/Synchro_Cancel/Synchro_Cancel_Over
@onready var synchro_cancel_text = $MarginContainer/Panel/Synchro_Inven/Synchro_Cancel/Synchro_Cancel_Text
@onready var synchro_unequip_normal = $MarginContainer/Panel/Synchro_Inven/Synchro_Unequip/Synchro_Unequip_Normal
@onready var synchro_unequip_over = $MarginContainer/Panel/Synchro_Inven/Synchro_Unequip/Synchro_Unequip_Over
@onready var synchro_unequip_text = $MarginContainer/Panel/Synchro_Inven/Synchro_Unequip/Synchro_Unequip_Text

@onready var equip_texture = $MarginContainer/Panel/Equip_Desc/Equip_Panel/Equip_Texture
@onready var equip_potion = $MarginContainer/Panel/Equip_Desc/Equip_Panel/AnimatedSprite2D

@onready var middle_weapons = $MarginContainer/Panel/Equip_Desc/MarginContainer/Weapon
@onready var middle_accessory = $MarginContainer/Panel/Equip_Desc/MarginContainer/Accessory
@onready var middle_potion = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion


@onready var potion_amount_label = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion/MarginContainer/VBoxContainer/HBoxContainer2/Potion_Amount
@onready var potion_value_label = $MarginContainer/Panel/Equip_Desc/MarginContainer/Potion/MarginContainer/VBoxContainer/HBoxContainer3/Potion_Value

@onready var move_button = $MarginContainer/Panel/MoveButton

@onready var selected_weapon_text = $MarginContainer/Panel/Weapon_Inven/VBoxContainer/Item_Name
@onready var selected_accessory_text = $MarginContainer/Panel/Accessory_Inven/VBoxContainer/Item_Name
@onready var selected_synchro_text = $MarginContainer/Panel/Synchro_Inven/VBoxContainer/Item_Name

@onready var close_btn = $Close_Button

@onready var blocker = $Blocker

@onready var weapon_textures = [
	weapon1_texture,
	weapon2_texture,
	weapon3_texture,
	weapon4_texture,
	weapon5_texture,
]

@onready var weapon_normals = [
	weapon1_normal,
	weapon2_normal,
	weapon3_normal,
	weapon4_normal,
	weapon5_normal,
]

@onready var accessory_textures = [
	accessory1_texture,
	accessory2_texture,
	accessory3_texture,
	accessory4_texture,
]

@onready var accessory_normals = [
	accessory1_normal,
	accessory2_normal,
	accessory3_normal,
	accessory4_normal,
]

var weapon_panel: Array
var accessory_panel: Array

var selected_inven = 0

var selected_item_name = ""

var middle_potion_type = ""

var middle_type = ""

var equiped_weapons: Array = ["", "", "", "", ""]
var equiped_accessories: Array = ["", "", "", ""]
var equiped_synchro = ""

var synchro_rate = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	synchro_rate = Game.player.equipment.synchro_rate
	_set_middle("no")
	_set_right()
	_set_equip()
	_set_potion()
	blocker.visible = false
	_set_left_item_name(false, "")
	_set_right_language()
	if Game.player.equipment.theme == 0:
		_on_dark_mode_toggled(true)
	else:
		_on_dark_mode_toggled(false)
		
	
	weapon_panel.append_array([weapon1_panel, weapon2_panel, weapon3_panel, weapon4_panel, weapon5_panel])
	accessory_panel.append_array([accessory1_panel, accessory2_panel, accessory3_panel, accessory4_panel])

func _set_right_language():
	var lang_stat = LangData.player.stat.get(LangData.language)
	
	close_btn.text = LangData.system.system[LangData.language]["close"]
	
	char_data_text.text = lang_stat.get("data")
	level_text.text = lang_stat.get("level")
	stone_text.text = lang_stat.get("stone")
	hp_text.text = lang_stat.get("hp")
	eng_text.text = lang_stat.get("eng")
	defense_text.text = lang_stat.get("def")
	sp_text.text= lang_stat.get("sp")
	ms_text.text= lang_stat.get("speed")
	atk_text.text = lang_stat.get("atk")
	absorb_text.text = lang_stat.get("absb")
	adapt_text.text = lang_stat.get("adp")
	luck_text.text = lang_stat.get("luk")
	weight_text.text = lang_stat.get("wgt")
	reroll_text.text = lang_stat.get("reroll")
	reduce_rate_text.text = lang_stat.get("reduce rate")
	slow_text.text = lang_stat.get("slow")
	poison_text.text = lang_stat.get("poison")
	burn_text.text = lang_stat.get("burn")
	frost_text.text = lang_stat.get("frost")
	dark_text.text = lang_stat.get("dark")
	confuse_text.text = lang_stat.get("confuse")
	electric_text.text = lang_stat.get("electric")
	death_text.text = lang_stat.get("death")

func _set_middle_language():
	var lang_stat
	if middle_type == "weapon":
		var weapon_lv = Game.player.inventory.weapon[selected_item_name]["lv"]
		var weapon_type = Game.player.inventory.weapon[selected_item_name]["type"]
		var weapon_data = WeaponData.weapons[weapon_type].data[selected_item_name]
		lang_stat = LangData.weapon.weapon_detail.get(LangData.language)
		var lang_stat2 = LangData.weapon.weapon_name.get(LangData.language)
		var lang_stat3 = LangData.weapon.weapon_skill.get(LangData.language)
		var lang_stat4 = LangData.weapon.weapon_atk_type.get(LangData.language)
	
		if weapon_lv != 0:
			weapon_name_text.text = lang_stat2.get(selected_item_name) + " +" + weapon_lv
		else:
			weapon_name_text.text = lang_stat2.get(selected_item_name)
		weapon_skill_text.text = lang_stat3.get(weapon_data["skill"])
		weapon_type_text.text = lang_stat4.get(weapon_data["type"])
		weapon_engcost_text.text = lang_stat.get("eng cost")
		#weapon_atk_type_text.text = lang_stat4.get(weapon_data["type"])
		weapon_weight_text.text = lang_stat.get("weight")
		weapon_atk_text.text = lang_stat.get("atk")
		weapon_scale_text.text = lang_stat.get("scale")
		weapon_critical_text.text = lang_stat.get("cri")
		weapon_special_text.text = lang_stat.get("special")
	elif middle_type == "accessory":
		var data = AccData.data[selected_item_name]
		accessory_name_text.text = data["name"]
		accessory_wgt_text.text = "중량"
	else:
		lang_stat = LangData.potion.potion_equip.get(LangData.language)
		if middle_potion_type == "HP":
			if Game.player.potion.potion_stat["lv"] > 0:
				potion_name_text.text = lang_stat.get("hp") + " + " + str(Game.player.potion.potion_stat["lv"])
			else:
				potion_name_text.text = lang_stat.get("hp")
		else:
			if Game.player.potion.potion_stat["lv"] > 0:
				potion_name_text.text = lang_stat.get("eng") + " + " + str(Game.player.potion.potion_stat["lv"])
			else:
				potion_name_text.text = lang_stat.get("eng")
		potion_amount_text.text = lang_stat.get("amount")
		potion_value_text.text = lang_stat.get("heal")
		
func _set_right():
	var player_stat: Dictionary = Game.player.stat._set_final_all_stat(true)
	var weight = 0
	for i in Game.player.equipment.weapon:
		if i != null:
			var type = Game.player.inventory.weapon[i]["type"]
			var data = WeaponData.weapons[type].data[i]
			var weapon_weight = data["wgt"]
			weight += weapon_weight
	
	for i in Game.player.equipment.accessory:
		if i != null:
			var acc_wgt = AccData.data[i]["wgt"]
			weight += acc_wgt
	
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
		"weapon":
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
			
			weapon_textures[i].texture = WeaponData.weapons[weapon_value["type"]].data[weapon_value["name"]]["texture"]
			weapon_normals[i].visible = false
			equiped_weapons[i] = weapon_name
		else:
			weapon_textures[i].texture = null
			weapon_normals[i].visible = true
			equiped_weapons[i] = ""
	
	for i in 4:
		var accessory_name = Game.player.equipment.accessory[i]
		
		if accessory_name != null:
			accessory_textures[i].texture = AccData.data[accessory_name]["texture"]
			accessory_normals[i].visible = false
			equiped_accessories[i] = accessory_name
		else:
			accessory_textures[i].texture = null
			accessory_normals[i].visible = true
			equiped_accessories[i] = ""
	
	var synchro_name = Game.player.equipment.synchro
	
	synchro_texture.texture = SyncData.data[synchro_name]["texture"]
	equiped_synchro = synchro_name
		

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
		eng_potion.animation = "ENG"

func _on_weapon_1_mouse_entered() -> void:
	if equiped_weapons[0] == "":
		weapon1_normal.visible = false
		weapon1_over.visible = true
	
	weapon1_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_weapon_1_mouse_exited() -> void:
	if equiped_weapons[0] == "":
		weapon1_normal.visible = true
		weapon1_over.visible = false
	
	weapon1_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_1_pressed() -> void:
	_move_inven("weapon", 1)
	_reset_potion_panel_style()
	
	#if selected_panel == weapon1_panel:
		#_reset_equip_panel()
	#else:
		#for i in weapon_panel.size():
			#if i == 0:
				#weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#8C734B")
				#selected_panel = weapon_panel[i]
			#else:
				#weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_2_mouse_entered() -> void:
	if equiped_weapons[1] == "":
		weapon2_normal.visible = false
		weapon2_over.visible = true
	
	weapon2_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_weapon_2_mouse_exited() -> void:
	if equiped_weapons[1] == "":
		weapon2_normal.visible = true
		weapon2_over.visible = false
		
	weapon2_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_2_pressed() -> void:
	_move_inven("weapon", 2)
	_reset_potion_panel_style()


func _on_weapon_3_mouse_entered() -> void:
	if equiped_weapons[2] == "":
		weapon3_normal.visible = false
		weapon3_over.visible = true
	
	weapon3_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_weapon_3_mouse_exited() -> void:
	if equiped_weapons[2] == "":
		weapon3_normal.visible = true
		weapon3_over.visible = false
		
	weapon3_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_3_pressed() -> void:
	_move_inven("weapon", 3)
	_reset_potion_panel_style()


func _on_weapon_4_mouse_entered() -> void:
	if equiped_weapons[3] == "":
		weapon4_normal.visible = false
		weapon4_over.visible = true
	
	weapon4_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_weapon_4_mouse_exited() -> void:
	if equiped_weapons[3] == "":
		weapon4_normal.visible = true
		weapon4_over.visible = false
		
	weapon4_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_4_pressed() -> void:
	_move_inven("weapon", 4)
	_reset_potion_panel_style()


func _on_weapon_5_mouse_entered() -> void:
	if equiped_weapons[4] == "":
		weapon5_normal.visible = false
		weapon5_over.visible = true
	
	weapon5_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_weapon_5_mouse_exited() -> void:
	if equiped_weapons[4] == "":
		weapon5_normal.visible = true
		weapon5_over.visible = false
		
	weapon5_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_weapon_5_pressed() -> void:
	_move_inven("weapon", 5)
	_reset_potion_panel_style()


func _on_accessory_1_mouse_entered() -> void:
	if equiped_accessories[0] == "":
		accessory1_normal.visible = false
		accessory1_over.visible = true
	
	accessory1_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_accessory_1_mouse_exited() -> void:
	if equiped_accessories[0] == "":
		accessory1_normal.visible = true
		accessory1_over.visible = false
		
	accessory1_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_accessory_1_pressed() -> void:
	_move_inven("accessory", 1)
	_reset_potion_panel_style()


func _on_accessory_2_mouse_entered() -> void:
	if equiped_accessories[1] == "":
		accessory2_normal.visible = false
		accessory2_over.visible = true
	
	accessory2_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_accessory_2_mouse_exited() -> void:
	if equiped_accessories[1] == "":
		accessory2_normal.visible = true
		accessory2_over.visible = false
		
	accessory2_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_accessory_2_pressed() -> void:
	_move_inven("accessory", 2)
	_reset_potion_panel_style()


func _on_accessory_3_mouse_entered() -> void:
	if equiped_accessories[2] == "":
		accessory3_normal.visible = false
		accessory3_over.visible = true
	
	accessory3_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_accessory_3_mouse_exited() -> void:
	if equiped_accessories[2] == "":
		accessory3_normal.visible = true
		accessory3_over.visible = false
		
	accessory3_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_accessory_3_pressed() -> void:
	_move_inven("accessory", 3)
	_reset_potion_panel_style()


func _on_accessory_4_mouse_entered() -> void:
	if equiped_accessories[3] == "":
		accessory4_normal.visible = false
		accessory4_over.visible = true
	
	accessory4_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_accessory_4_mouse_exited() -> void:
	if equiped_accessories[3] == "":
		accessory4_normal.visible = true
		accessory4_over.visible = false
		
	accessory4_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_accessory_4_pressed() -> void:
	_move_inven("accessory", 4)
	_reset_potion_panel_style()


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


func _on_synchro_mouse_entered() -> void:
	synchro_panel.get_theme_stylebox("panel").border_color = Color("#8C734B")


func _on_synchro_mouse_exited() -> void:
	synchro_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")


func _on_synchro_pressed() -> void:
	_move_inven("synchro", 3)

func _reset_potion_panel_style():
	hp_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	eng_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	

func _reset_equip_panel():
	_set_middle_detail("", "no")
	for i in weapon_panel.size():
		weapon_panel[i].get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	for i in accessory_panel.size():
		accessory_panel[i].get_theme_stylebox("panel").border_color = Color("#2b2b2f")
	synchro_panel.get_theme_stylebox("panel").border_color = Color("#2b2b2f")

func _move_inven(type, num):
	#if FrontGlobal.play:
		#if type == "weapon":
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
		elif synchro_inven.position.x > -29:
			tween.tween_property(synchro_inven, "position:x", -1170, 0.2)
		weapon_inven_grid._close()
		accessory_inven_grid._close()
		synchro_rate = Game.player.equipment.synchro_rate
		_reset_equip_panel()
		_set_right()
	elif type == "weapon":
		move_button.visible = true
		blocker.visible = true
		tween.tween_property(weapon_inven, "position:x", -28, 0.2)
		weapon_inven_grid._reset_inven()
		weapon_inven_grid._set_equiped_item(equiped_weapons[0], equiped_weapons[1], equiped_weapons[2], equiped_weapons[3], equiped_weapons[4], num)
	elif type == "accessory":
		move_button.visible = true
		blocker.visible = true
		tween.tween_property(accessory_inven, "position:x", -28, 0.2)
		accessory_inven_grid._reset_inven()
		accessory_inven_grid._set_equiped_item(equiped_accessories[0], equiped_accessories[1], equiped_accessories[2], equiped_accessories[3], num)
	elif type == "synchro":
		move_button.visible = true
		blocker.visible = true
		tween.tween_property(synchro_inven, "position:x", -28, 0.2)
		synchro_inven_grid._reset_inven()
		synchro_inven_grid._set_equiped_item(equiped_synchro)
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
	var num = selected_inven - 1
	if equiped_weapons[num] == selected_item_name:
		return
	
	Game.player._equip_item(selected_item_name, "weapon", selected_inven)
	
	if index != -1:
		Game.player._equip_item(equiped_weapons[num], "weapon", index+1)
	
	_move_inven("close", 0)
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
	var index = Game.player.equipment.accessory.find(selected_item_name)
	var num = selected_inven - 1
	if equiped_weapons[num] == selected_item_name:
		return
	
	Game.player._equip_item(selected_item_name, "accessory", selected_inven)
	
	if index != -1:
		Game.player._equip_item(equiped_weapons[num], "accessory", index+1)
	
	_move_inven("close", 0)
	_set_equip()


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


func _on_accessory_unequip_mouse_entered() -> void:
	accessory_unequip_normal.visible = false
	accessory_unequip_over.visible = true
	accessory_unequip_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_accessory_unequip_mouse_exited() -> void:
	accessory_unequip_normal.visible = true
	accessory_unequip_over.visible = false
	accessory_unequip_text.add_theme_color_override("font_color", Color.WHITE)


func _on_accessory_unequip_pressed() -> void:
	match selected_inven:
		1: Game.player._equip_item("", "accessory", 1)
		2: Game.player._equip_item("", "accessory", 2)
		3: Game.player._equip_item("", "accessory", 3)
		4: Game.player._equip_item("", "accessory", 4)
	
	_move_inven("close", 0)
	_set_equip()


func _on_synchro_apply_mouse_entered() -> void:
	synchro_apply_normal.visible = false
	synchro_apply_over.visible = true
	synchro_apply_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_synchro_apply_mouse_exited() -> void:
	synchro_apply_normal.visible = true
	synchro_apply_over.visible = false
	synchro_apply_text.add_theme_color_override("font_color", Color.WHITE)


func _on_synchro_apply_pressed() -> void:
	Game.player._set_synchro_rate(synchro_rate)
	if equiped_synchro == selected_item_name:
		return
	
	Game.player._equip_item(selected_item_name, "synchro", 0)
	
	_move_inven("close", 0)
	_set_equip()


func _on_synchro_cancel_mouse_entered() -> void:
	synchro_cancel_normal.visible = false
	synchro_cancel_over.visible = true
	synchro_cancel_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_synchro_cancel_mouse_exited() -> void:
	synchro_cancel_normal.visible = true
	synchro_cancel_over.visible = false
	synchro_cancel_text.add_theme_color_override("font_color", Color.WHITE)


func _on_synchro_unequip_mouse_entered() -> void:
	accessory_unequip_normal.visible = false
	accessory_unequip_over.visible = true
	accessory_unequip_text.add_theme_color_override("font_color", Color("#8C734B"))


func _on_synchro_unequip_mouse_exited() -> void:
	accessory_unequip_normal.visible = true
	accessory_unequip_over.visible = false
	accessory_unequip_text.add_theme_color_override("font_color", Color.WHITE)


func _on_synchro_unequip_pressed() -> void:
	Game.player._equip_item("", "synchro", 0)
	
	_move_inven("close", 0)
	_set_equip()


func _on_synchro_cancel_pressed() -> void:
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
		_set_left_item_name(false, "")
		return
		
	if item_type == "potion":
		middle_potion_type = item_name
		_set_middle_language()
		match item_name:
			"HP":
				equip_texture.visible = false
				equip_potion.visible = true
				equip_potion.animation = "HP"
				potion_amount_label.text = str(Game.player.potion.potion_stat["hp"])
				potion_value_label.text = str(Game.player.potion.potion_stat["hp_heal"])
			"ENG":
				equip_texture.visible = false
				equip_potion.visible = true
				equip_potion.animation = "ENG"
				potion_amount_label.text = str(Game.player.potion.potion_stat["eng"])
				potion_value_label.text = str(Game.player.potion.potion_stat["eng_heal"])
	else:
		equip_texture.visible = true
		equip_potion.visible = false
		var data
		if item_type == "weapon":
			var type = Game.player.inventory.weapon[item_name]["type"]
			data = WeaponData.weapons[type].data[item_name]
			_set_middle_language()
			_set_middle_weapon_detail(item_name)
			_set_left_item_name(true, "weapon")
		elif item_type == "accessory":
			data = AccData.data[item_name]
			_set_middle_language()
			_set_middle_accessory_detail(item_name)
			_set_left_item_name(true, "accessory")
		elif item_type == "synchro":
			data = SyncData.data[item_name]
			_set_middle_synchro_detail()
			_set_left_item_name(true, "synchro")
			
		equip_texture.texture = data["texture"]

func _set_middle_weapon_detail(item_name):
	var type = Game.player.inventory.weapon[item_name]["type"]
	var data = WeaponData.weapons[type].data[item_name]
	weapon_eng_cost_value.text = str(data["skill_eng"])
	weapon_weight_value.text = str(data["wgt"])
	weapon_atk_value.text = str(data["atk"])
	weapon_scale_value.text = str(Game.player.equipment._set_weapon_scale(data["scale"]))
	weapon_critical_value.text = str(int(data["cri"] * 100))

func _set_middle_accessory_detail(item_name):
	var data = AccData.data[item_name]
	
	accessory_desc_text.text = str(data["desc"])
	accessory_wgt_value.text = str(data["wgt"])

func _set_middle_synchro_detail():
	match synchro_rate:
		0: 
			synchro_0_button.button_pressed = true
			_on_synchro_0_toggled(true)
		50: 
			synchro_50_button.button_pressed = true
			_on_synchro_50_toggled(true)
		100: 
			synchro_100_button.button_pressed = true
			_on_synchro_100_toggled(true)

func _set_left_item_name(selected, type):
	var lang_stat
	if selected:
		match type:
			"weapon": 
				lang_stat = LangData.weapon.weapon_name.get(LangData.language)
				
				if lang_stat.get(selected_item_name) == null:
					selected_weapon_text.text = "테스트 용 아이템"
				else:
					selected_weapon_text.text = lang_stat.get(selected_item_name)
			"accessory": 
				lang_stat = LangData.accessory.accessory_name.get(LangData.language)
				
				if lang_stat.get(selected_item_name) == null:
					selected_accessory_text.text = "테스트 용 아이템"
				else:
					selected_accessory_text.text = lang_stat.get(selected_item_name)
			"synchro": 
				lang_stat = LangData.synchro.synchro_name.get(LangData.language)
				
				if lang_stat.get(selected_item_name) == null:
					selected_synchro_text.text = "테스트 용 아이템"
				else:
					selected_synchro_text.text = lang_stat.get(selected_item_name)
	else:
		selected_weapon_text.text = ""
		selected_accessory_text.text = ""
		selected_synchro_text.text = ""

func _close_equip():
	_move_inven("close", 0)
	_reset_potion_panel_style()


func _on_weapon_gui_input(event: InputEvent, extra_arg_0: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			if equiped_weapons[extra_arg_0-1] != "":
				selected_inven = extra_arg_0
				_on_weapon_unequip_pressed()
	
			
func _on_accessory_gui_input(event: InputEvent, extra_arg_0: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			if equiped_accessories[extra_arg_0-1] != "":
				selected_inven = extra_arg_0
				_on_accessory_unequip_pressed()


func _on_dark_mode_toggled(toggled_on: bool) -> void:
	var style = synchro_show_back.get_theme_stylebox("panel")
	if toggled_on:
		Game.player._set_equipmetn_theme(0)
		style.region_rect = Rect2(0, 0, 1232, 1673)
	else:
		Game.player._set_equipmetn_theme(1)
		style.region_rect = Rect2(1232, 0, 1232, 1673)
		


func _on_synchro_0_toggled(toggled_on: bool) -> void:
	if toggled_on:
		synchro_rate = 0
		if selected_item_name == "human":
			synchro_ani.play(selected_item_name)
		else:
			synchro_ani.play(selected_item_name + "_synchro_0")


func _on_synchro_50_toggled(toggled_on: bool) -> void:
	if toggled_on:
		synchro_rate = 50
		if selected_item_name == "human":
			synchro_0_button.button_pressed = true
			_on_synchro_0_toggled(true)
		else:
			if selected_item_name == "shark":
				while synchro_rate == 50:
					synchro_ani.play(selected_item_name + "_synchro_50_1")

					await get_tree().create_timer(5.0).timeout
					if synchro_rate == 50:
						synchro_ani.play([selected_item_name + "_synchro_50_2", selected_item_name + "_synchro_50_2"].pick_random())

					await synchro_ani.animation_finished


func _on_synchro_100_toggled(toggled_on: bool) -> void:
	if toggled_on:
		synchro_rate = 100
		if selected_item_name == "human":
			synchro_0_button.button_pressed = true
			_on_synchro_0_toggled(true)
		else:
			synchro_ani.play(selected_item_name + "_synchro_100")


func _on_close_button_pressed() -> void:
	self.visible = false
	_set_middle("no")
	_move_inven("close", 0)
	_set_left_item_name(false, "")
