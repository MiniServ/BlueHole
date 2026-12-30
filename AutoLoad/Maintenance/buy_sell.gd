extends RefCounted

var selled = []
var lodcked = []

#구매 아이템 설정
func _set_item():
	var item: Array
	for i in WeaponData.weapons.values():
		if not i.data.values().is_empty():
			for a in i.data.values():
				if !selled.has(a["name"]) and !lodcked.has(a["name"]):
					var item_dic: Dictionary
					item_dic["name"] = a["name"]
					item_dic["item_type"] = a["type"]
					item_dic["type"] = "weapon"
					item.append(item_dic)
					
	for i in AccData.data.values():
		if not i.values().is_empty():
			if !selled.has(i["name"]) and !lodcked.has(i["name"]):
				var item_dic: Dictionary
				item_dic["name"] = i["name"]
				item_dic["item_type"] = ""
				item_dic["type"] = "accessory"
				item.append(item_dic)
					
	for i in SyncData.data.values():
		if not i.values().is_empty():
			if !selled.has(i["name"]) and !lodcked.has(i["name"]) and i["name"] != "human":
				var item_dic: Dictionary
				item_dic["name"] = i["name"]
				item_dic["item_type"] = ""
				item_dic["type"] = "synchro"
				item.append(item_dic)
	
	return item

#팔림 아이템 설정
func _set_selled_item():
	var item: Array
	for i in WeaponData.weapons.values():
		if not i.data.values().is_empty():
			for a in i.data.values():
				if selled.has(a["name"]):
					var item_dic: Dictionary
					item_dic["name"] = a["name"]
					item_dic["item_type"] = a["type"]
					item_dic["type"] = "weapon"
					item.append(item_dic)
					
	for i in AccData.data.values():
		if not i.values().is_empty():
			if selled.has(i["name"]):
				var item_dic: Dictionary
				item_dic["name"] = i["name"]
				item_dic["item_type"] = ""
				item_dic["type"] = "accessory"
				item.append(item_dic)
					
	for i in SyncData.data.values():
		if not i.values().is_empty():
			if selled.has(i["name"]):
				var item_dic: Dictionary
				item_dic["name"] = i["name"]
				item_dic["item_type"] = ""
				item_dic["type"] = "synchro"
				item.append(item_dic)
	
	return item

#잠김 아이템 설정
func _set_locked_item():
	var item: Array
	for i in WeaponData.weapons.values():
		if not i.data.values().is_empty():
			for a in i.data.values():
				if lodcked.has(a["name"]):
					var item_dic: Dictionary
					item_dic["name"] = a["name"]
					item_dic["item_type"] = a["type"]
					item_dic["type"] = "weapon"
					item.append(item_dic)
					
	for i in AccData.data.values():
		if not i.values().is_empty():
			if lodcked.has(i["name"]):
				var item_dic: Dictionary
				item_dic["name"] = i["name"]
				item_dic["item_type"] = ""
				item_dic["type"] = "accessory"
				item.append(item_dic)
					
	for i in SyncData.data.values():
		if not i.values().is_empty():
			if lodcked.has(i["name"]):
				var item_dic: Dictionary
				item_dic["name"] = i["name"]
				item_dic["item_type"] = ""
				item_dic["type"] = "synchro"
				item.append(item_dic)
	
	return item

#아이템 구매(아이템 이름)
func _buy_item(name):
	selled.append(name)

#아이템 판매(아이템 이름)
func _sell_item(name):
	selled.erase(name)
