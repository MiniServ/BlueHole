extends RefCounted

var buy_sell = preload("res://AutoLoad/Maintenance/buy_sell.gd").new()
var weapon = preload("res://AutoLoad/Maintenance/weapon_upgrade.gd").new()

#무기 강화(무기 이름)
func _weapon_upgrade(name):
	Game.player._weapon_upgrade(name)
	Game.player.inventory.weapon[name]["lv"] += 1
	
	Game.save._save_inventory()

#무기 강화 초기화(무기 이름)
func _reset_weapon_upgrade(name):
	Game.player._reset_weapon_upgrade(name)
	Game.player.inventory.weapon[name]["lv"] = 0
	
	Game.save._save_inventory()

#아이템 구매(아이템 이름, 아이템 타입, 아이템 종류)
func _buy_item(name, item_type, type):
	buy_sell._buy_item(name)
	Game.player._buy_item(name, item_type, type, true)
	
	Game.save._save_buy_sell()

#아이템 판매(아이템 이름, 아이템 타입, 아이템 종류)
func _sell_item(name, item_type, type):
	buy_sell._sell_item(name)
	Game.player._sell_item(name, item_type, type, true)
	
	Game.save._save_buy_sell()
