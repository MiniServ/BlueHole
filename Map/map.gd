extends Control

@onready var bg = $Background

@onready var shop = $Maintenance
@onready var equip = $Equipment
@onready var inven = $Inventory

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_texture_button_pressed() -> void:
	get_tree().call_group("stage_button", "_reset_focus")


func _on_texture_button_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if event.button_mask & MOUSE_BUTTON_MASK_LEFT:
			bg.position.y += event.relative.y
			bg.position.y = clampf(bg.position.y, -2900, 0)
