extends Control
var typed_char = ""
var password = "love"
var max_char = 4
@onready var display_label = $password
@onready var display_label2 = $error_message
var pressed = false
func _unhandled_input(event):
	if event is InputEventKey and event.pressed:
		if event.unicode > 0:
			if typed_char.length() < 4:
				typed_char += char(event.unicode)
				
				display_label.text = "*".repeat(typed_char.length())	
					
		if event.keycode == KEY_BACKSPACE:
			if typed_char.length() >0:
				typed_char = typed_char.substr(0,typed_char.length() - 1)
				display_label.text = "*".repeat(typed_char.length())
			if typed_char.length() ==0:
				display_label2.text = ""

func _on_button_pressed() -> void:
	if typed_char == password:
		get_tree().change_scene_to_file(GlobalScript.previous_scene_path)
		GlobalScript.back_to_game = true
		GlobalScript.door_unlocked = true
	else:
		display_label2.text = "wrong password"
		GlobalScript.door_unlocked = false
func _on_button_2_pressed() -> void:
	
	GlobalScript.back_to_game = true
	get_tree().change_scene_to_file(GlobalScript.previous_scene_path)
