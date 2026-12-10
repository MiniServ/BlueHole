extends Resource

class_name SyncData

static var data: Dictionary ={
	#인간
	"human": {
		"name": "human",
		"texture": preload("res://Art/item/synchro/동기화_휴먼.png"),
		"desc": "공격력 6 증가",
		"effect_stat": "atk",
		"effect_value": 5,
		"weight": 1,
		"cost": 1000,
	},
	#상어
	"shark": {
		"name": "shark",
		"texture": preload("res://Art/item/synchro/동기화_상어.png"),
		"desc": "공격력 6 증가",
		"effect_stat": "atk",
		"effect_value": 5,
		"weight": 1,
		"cost": 1000,
	},
}
