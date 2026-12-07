extends RefCounted

#플레이어 강화 재화
func _player_upgrade_cost(use, level):
	var cost = 5000
	cost += ceili(level ** 2 * 30)
	
	if use:
		Game.player.soulstone -= cost
	else:
		return cost

#플레이어 강화 리셋
func _reset_player_upgrade_cost():
	var cost = 0
	for i in Game.player.level:
		cost += 5000 + ceili(i ** 2 * 30)
	
	Game.player.soulstone += cost

#포션 업글 재화
func _potion_upgrade_cost(use):
	var cost = 5000
	
	if use:
		Game.player.soulstone -= cost
	else:
		return cost

#포션 업글 리셋(테스트용)
func _reset_potion_upgrade_cost():
	var cost = 0
	for i in Game.player.potion.potion_stat["lv"]:
		cost += 5000
	
	Game.player.soulstone += cost

#무기 강화 재화
func _weapon_upgrade_cost(use, name):
	var cost = 5000
	var weapon: Dictionary = Game.player.inventory.weapon[name]
	for i in weapon["lv"]:
		cost += ceili(cost * 0.2)
	if use:
		Game.player.soulstone -= cost
		print(cost)
	else:
		return cost

#무기 강화 리셋
func _reset_weapon_upgrade_cost(name):
	var value = 5000
	var cost = 5000
	var weapon: Dictionary = Game.player.inventory.weapon[name]
	for i in weapon["lv"]-1:
		value += ceili(value * 0.2)
		cost += value
	
	Game.player.soulstone += cost

#아이템 구매 재화
func _buy_item_cost(name, item_type, type, use):
	var cost
	match type:
		"weapon": cost = WeaponData.weapons[item_type].data[name]["cost"]
		"accessory": cost = AccData.data[name]["cost"]
		"syncro": cost = SyncData.data[name]["cost"]
	
	if use:
		Game.player.soulstone -= cost
	else:
		return cost

#아이템 판매 재화
func _sell_item_cost(name, item_type, type, use):
	var cost = 100
	
	if type == "weapon":
		var value = 5000
		var weapon: Dictionary = Game.player.inventory.weapon[name]
		for i in weapon["lv"]-1:
			value += ceili(value * 0.2)
			
		value = roundi(value * 0.6)
		cost += value
	
	if use:
		Game.player.soulstone += cost
	else:
		return cost
