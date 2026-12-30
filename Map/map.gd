extends Control

@onready var bg = $Background

@onready var map_player = $Map_Player

@onready var shop = $Maintenance
@onready var equip = $Equipment
@onready var inven = $Inventory

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_set_ui()


func _set_ui():
	if Game.player.map_ui:
		map_player.visible = true
	else:
		map_player.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		if shop.visible:
			shop._on_close_button_pressed()
		elif equip.visible:
			equip._on_close_button_pressed()
		elif inven.visible:
			inven._on_close_button_pressed()
			
	if Input.is_action_just_pressed("ui_mode"):
		if Game.player.map_ui:
			Game.player._toggle_ui("map")
			_set_ui()
		else:
			Game.player._toggle_ui("map")
			_set_ui()
			

func _on_texture_button_pressed() -> void:
	get_tree().call_group("stage_button", "_reset_focus")


func _on_texture_button_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if event.button_mask & MOUSE_BUTTON_MASK_LEFT:
			bg.position.y += event.relative.y
			bg.position.y = clampf(bg.position.y, -2900, 0)
