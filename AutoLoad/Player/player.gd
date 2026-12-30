extends RefCounted

var stat = preload("res://AutoLoad/Player/stat.gd").new()
var currency = preload("res://AutoLoad/Player/currency.gd").new()
var potion = preload("res://AutoLoad/Player/potion.gd").new()
var inventory = preload("res://AutoLoad/Player/inventory.gd").new()
var equipment = preload("res://AutoLoad/Player/equipment.gd").new()
var combat = preload("res://AutoLoad/Player/combat.gd").new()

var level = 0
var soulstone = 10000000
var map_ui = true

#레벨 설정
func _set_level():
	var a = 0
	for i in stat.stat_up.values():
		a += i
	
	level = a

#플레이어 강화
func _apply_player_upgrade(data, point):
	stat._apply_player_upgrade_stat(data)
	for i in point:
		currency._player_upgrade_cost(true, i)
	
	level += point
	
	Game.save._save_player()
	Game.save._save_stat()

#플레이어 강화 초기화
func _reset_player_upgrade():
	stat._reset_player_upgrade_stat()
	currency._reset_player_upgrade_cost()
	_set_level()
	Game.save._save_player()
	Game.save._save_stat()

#포션 강화
func _potion_upgrade():
	potion._potion_upgrade(true)
	currency._potion_upgrade_cost(true)
	
	Game.save._save_player()
	Game.save._save_potion()

#포션 강화 초기화(테스트용)
func _reset_potion_upgrade():
	currency._reset_potion_upgrade_cost()
	potion._potion_reset()
	
	Game.save._save_player()
	Game.save._save_potion()

#무기 강화
func _weapon_upgrade(name):
	currency._weapon_upgrade_cost(true, name)
	
	Game.save._save_player()

#무기 강화 초기화(테스트용)
func _reset_weapon_upgrade(name):
	currency._reset_weapon_upgrade_cost(name)
	
	Game.save._save_player()

#아이템 구매
func _buy_item(name, item_type, type, use):
	currency._buy_item_cost(name, item_type, type, use)
	match type:
		"weapon": inventory._add_weapon(name, item_type)
		"accessory": inventory._add_accessory(name)
		"synchro": inventory._add_synchro(name)
	
	Game.save._save_inventory()
	Game.save._save_player()

#아이템 판매
func _sell_item(name, item_type, type, use):
	currency._sell_item_cost(name, item_type, type, use)
	match type:
		"weapon": inventory._erase_weapon(name)
		"accessory": inventory._erase_accessory(name)
		"synchro": inventory._erase_synchro(name)
	
	Game.save._save_inventory()
	Game.save._save_player()

#아이쳄 장착
func _equip_item(item_name:String, type: String, num: int):
	equipment._equip_item(item_name, type, num)
	
	Game.save._save_equipment()

func _set_synchro_rate(rate):
	equipment.synchro_rate = rate
	
	Game.save._save_equipment()

func _set_equipmetn_theme(theme):
	equipment.theme = theme
	
	Game.save._save_equipment()

#아이템 잠금 변경
func _change_item_lock(name, type, lock):
	if lock:
		inventory.get(type)[name]["lock"] = true
	else:
		inventory.get(type)[name]["lock"] = false
		
	Game.save._save_inventory()

#UI모드 변경
func _toggle_ui(type):
	match type:
		"map": 
			if map_ui:
				map_ui = false
			else:
				map_ui = true
	
	Game.save._save_player()
