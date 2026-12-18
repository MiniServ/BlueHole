extends Button

@onready var clear = $Clear
@onready var focus = $Focus
@onready var stage_info = $Stage_Info
@onready var stage_info_text = $Stage_Info/Stage_Info_Text

func _on_pressed() -> void:
	if focus.visible:
		get_tree().call_group("stage_button", "_reset_focus")
	else:
		get_tree().call_group("stage_button", "_reset_focus")
		focus.visible = true
		stage_info.visible = true
		stage_info_text.text = str(self.name) + "\n 해수면"
		focus.play()

func _reset_focus():
	focus.visible = false
	stage_info.visible = false
	focus.stop()

func _on_clear():
	clear.visible = true
