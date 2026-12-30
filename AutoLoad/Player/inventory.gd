extends RefCounted

var weapon: Dictionary

var accessory: Dictionary

var synchro: Dictionary = {
	"human":{
		"name": "human",
		"lock": false,
		},
	}

#무기 인벤토리 추가
func _add_weapon(name, type):
	weapon[name] = {
		"name": name,
		"type": type,
		"lv": 0,
		"lock": false,
	}

#무기 인벤토리 삭제
func _erase_weapon(name):
	weapon.erase(name)

#악세 인벤토리 추가
func _add_accessory(name):
	accessory[name] = {
		"name": name,
		"lock": false,
	}

#무기 인벤토리 삭제
func _erase_accessory(name):
	accessory.erase(name)


#동기화 인벤토리 추가
func _add_synchro(name):
	synchro[name] = {
		"name": name,
		"lock": false,
	}

#동기화 인벤토리 삭제
func _erase_synchro(name):
	synchro.erase(name)
