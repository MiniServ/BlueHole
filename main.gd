extends Control

@onready var background = $Back
@onready var cloud = $Back/Cloud

@onready var btn_container = $ButtonContainer
@onready var btn_start = $ButtonContainer/Start
@onready var btn_setting = $ButtonContainer/Setting
@onready var btn_exit = $ButtonContainer/Exit

var input = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	cloud.rotation_degrees -= 0.4 * delta

func _input(event: InputEvent) -> void:
	if event is InputEventKey or event is InputEventMouseButton:
		if event.pressed and !input:
			input = true
			var tween = create_tween()
			tween.tween_property(background, "scale", Vector2(1.3, 1.3), 0.5)
			await  get_tree().create_timer(0.2).timeout
			btn_container.visible = true

func _on_start_mouse_entered() -> void:
	btn_start.add_theme_font_size_override("font_size", 77)


func _on_start_mouse_exited() -> void:
	btn_start.add_theme_font_size_override("font_size", 70)


func _on_setting_mouse_entered() -> void:
	btn_setting.add_theme_font_size_override("font_size", 77)


func _on_setting_mouse_exited() -> void:
	btn_setting.add_theme_font_size_override("font_size", 70)


func _on_exit_mouse_entered() -> void:
	btn_exit.add_theme_font_size_override("font_size", 77)


func _on_exit_mouse_exited() -> void:
	btn_exit.add_theme_font_size_override("font_size", 70)


func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Map/map.tscn")
