extends RefCounted

var weapon = preload("res://AutoLoad/Maintenance/weapon_upgrade.gd").new()

#무기 강화
func _weapon_upgrade(name):
	Game.player._weapon_upgrade(name)
	Game.player.inventory.weapon[name]["lv"] += 1
	
	Game.save._save_inventory()

#무기 강화 초기화
func _reset_weapon_upgrade(name):
	Game.player._reset_weapon_upgrade(name)
	Game.player.inventory.weapon[name]["lv"] = 0
	
	Game.save._save_inventory()
