extends RefCounted

var save_player = preload("res://AutoLoad/SaveLoad/save_player.gd").new()
var save_stat = preload("res://AutoLoad/SaveLoad/save_stat.gd").new()
var save_potion = preload("res://AutoLoad/SaveLoad/save_potion.gd").new()
var save_inventory = preload("res://AutoLoad/SaveLoad/save_inventory.gd").new()
var save_buy_sell = preload("res://AutoLoad/SaveLoad/save_buy_sell.gd").new()
var save_equipment = preload("res://AutoLoad/SaveLoad/save_equipment.gd").new()

func _load_all():
	save_stat._load()
	save_player._load()
	save_potion._load()
	save_inventory._load()
	save_buy_sell._load()
	save_equipment._load()

func _save_stat():
	save_stat._save()

func _load_stat():
	save_stat._load()

func _save_player():
	save_player._save()

func _load_player():
	save_player._load()

func _save_potion():
	save_potion._save()

func _load_potion():
	save_potion._load()

func _save_inventory():
	save_inventory._save()

func _load_inventory():
	save_inventory._load()

func _save_buy_sell():
	save_buy_sell._save()

func _load_buy_sell():
	save_buy_sell._load()

func _save_equipment():
	save_equipment._save()

func _load_equipment():
	save_equipment._load()
