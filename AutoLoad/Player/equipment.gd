extends RefCounted

var weapon: Array = [null, null, null, null, null]

var accessory: Array = [null, null, null, null]

var syncro = null

#장비 테마 0: 블랙, 1: 화이트
var theme = 0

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
		"syncro": 
			if item_name == "":
				syncro = null
			else:
				syncro = item_name
	
