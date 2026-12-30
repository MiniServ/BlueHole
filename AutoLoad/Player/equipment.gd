extends RefCounted

var weapon: Array = [null, null, null, null, null]

var accessory: Array = [null, null, null, null]

var synchro = "human"

#장비 테마 0: 블랙, 1: 화이트
var theme = 0

#동기화 강도
var synchro_rate = 0

func _equip_item(item_name:String, type: String, num: int):
	match type:
		"weapon": 
			if item_name == "":
				weapon[num-1] = null
			else:
				weapon[num-1] = item_name
		"accessory": 
			if item_name == "":
				accessory[num-1] = null
			else:
				accessory[num-1] = item_name
		"synchro": 
			if item_name == "":
				synchro = "human"
			else:
				synchro = item_name
	
func _set_weapon_scale(scale):
	if scale >= 1.4:
		return "S"
	elif scale >= 1.0:
		return "A"
	elif scale >= 0.75:
		return "B"
	elif scale >= 0.45:
		return "C"
	elif scale >= 0.25:
		return "D"
	else:
		return "E"
	
