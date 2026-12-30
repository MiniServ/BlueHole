extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_shop_pressed() -> void:
	get_parent().shop.visible = true
	get_parent().shop._set_synchro()


func _on_inventory_pressed() -> void:
	get_parent().inven.visible = true
	get_parent().inven._reset_item()


func _on_equipment_pressed() -> void:
	get_parent().equip.visible = true
	get_parent().equip._set_potion()


func _on_exit_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")
