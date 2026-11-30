extends RefCounted

#무기 강화(type: 0: 강화 전 스탯, 1: 강화 후 스탯, 2: 강화)
func _get_weapon_upgrade(name, type):
	var final: Dictionary
	var weapon: Dictionary = Game.player.inventory.weapon[name]
	var weapon_data = WeaponData.weapons[weapon["type"]].data[name]
	var value = weapon_data["atk"]
	match type:
		0:
			for i in weapon["lv"]:
				value += maxi(1, roundi(value * 0.05))
			
			final["lv"] = weapon["lv"]
			final["atk"] = value
			final["cnt"] = weapon_data["cnt"]
		1:
			var lv = weapon["lv"]+1
			for i in lv:
				value += maxi(1, roundi(value * 0.05))
			
			final["lv"] = lv
			final["atk"] = value
			final["cnt"] = weapon_data["cnt"]
		2:
			Game.player.currency
			Game.player.inventory.weapon[name]["lv"] += 1
	
	return final

func _get_weapon_atk(name):
	var weapon: Dictionary = Game.player.inventory.weapon[name]
	var weapon_data = WeaponData.weapons[weapon["type"]].data[name]
	var value = weapon_data["atk"]
	for i in weapon["lv"]:
		value += maxi(1, roundi(value * 0.05))
	
	return value

func _get_next_weapon_atk(name):
	var weapon: Dictionary = Game.player.inventory.weapon[name]
	var weapon_data = WeaponData.weapons[weapon["type"]].data[name]
	var value = weapon_data["atk"]
	for i in weapon["lv"]+1:
		value += maxi(1, roundi(value * 0.05))
	
	return value
