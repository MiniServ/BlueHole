extends Node2D

var arr: Array
var dic: Dictionary
var str: String
var inst = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#dic = Game.player._set_final_all_stat()
	#print(dic)
	#inst = Game.player.currency._weapon_upgrade_cost(true, "anchovy")
	#print(inst)
	arr = Game.maintenance.buy_sell._set_item()
	print(arr)
	print(Game.player.soulstone)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
