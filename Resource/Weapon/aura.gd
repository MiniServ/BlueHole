extends RefCounted
#지속

var data: Dictionary ={
	#초음파발생기
	"sonic_generator": {
		"name": "sonic_generator",
		"texture": preload("res://Art/weapon/초음파발생기.png"),
		"type": "aura",
		"desc": "",
		"atk": 3,
		"cri": 0.05,
		"cri_dmg": 1.25,
		"skill": "reinforce",
		"wgt": 1,
		"cnt": 1,
		"cost": 1000,
	}
}
