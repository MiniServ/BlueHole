extends CanvasLayer

@onready var mouse_cursor = $Cursor

var was_pressed := false

var click = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	mouse_cursor.play("default")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var screen_pos = get_viewport().get_mouse_position()
	#if !click:
		#mouse_cursor.position = screen_pos + Vector2(36, 36)
	#else:
		#mouse_cursor.position = screen_pos
	
	
	mouse_cursor.position = screen_pos + Vector2(11.5, 11.5)

	var is_pressed := Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	if !click:
		if is_pressed != was_pressed:
			if is_pressed:
				mouse_cursor.play("click")
			else:
				mouse_cursor.play("default")

		was_pressed = is_pressed

func _mouse_cursor_default() -> void:
	click = false
	mouse_cursor.scale = Vector2(0.5, 0.5)
	#await get_tree().create_timer(0.01).timeout
	mouse_cursor.play("default")

func _mouse_cursor_lock() -> void:
	click = true
	mouse_cursor.scale = Vector2(1.0, 1.0)
	mouse_cursor.play("lock")

func _mouse_cursor_unlock() -> void:
	click = true
	mouse_cursor.scale = Vector2(1.0, 1.0)
	mouse_cursor.play("unlock")
