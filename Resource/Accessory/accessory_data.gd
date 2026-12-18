extends Resource

class_name AccData

static var data: Dictionary ={
	#체력 증가
	"hp_acc": {
		"name": "hp_acc",
		"texture": preload("res://Art/item/soul_coin.png"),
		"desc": "최대 체력이 증가한다.",
		"wgt": 10,
		"effect_stat": "hp",
		"effect_value": 5,
		"cost": 1000,
	},
	#체력 많이 증가
	"hp_more_acc": {
		"name": "hp_more_acc",
		"texture": preload("res://Art/item/coin.png"),
		"desc": "최대 체력이 크게 증가한다.",
		"wgt": 15,
		"effect_stat": "hp",
		"effect_value": 10,
		"cost": 1000,
	},
}
