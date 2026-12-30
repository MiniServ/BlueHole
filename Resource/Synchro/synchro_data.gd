extends Resource

class_name SyncData

static var data: Dictionary ={
	#인간
	"human": {
		"name": "human",
		"texture": preload("res://Art/item/synchro/동기화_휴먼.png"),
		"desc": "인간형은 옛날 유명한 수영선수가 모델이라고 한다. 박사가 그 선수의 팬이였다.",
		"effect_stat": {
			"hp": 5,
			"eng": 5,
			"ms": 5
		},
		"weight": 1,
		"cost": 1000,
	},
	#상어
	"shark": {
		"name": "shark",
		"texture": preload("res://Art/item/synchro/동기화_상어.png"),
		"desc": "상어 어쩌고 저쩌고",
		"effect_stat": {
			"atk": 5,
		},
		"weight": 1,
		"cost": 1000,
	},
}
