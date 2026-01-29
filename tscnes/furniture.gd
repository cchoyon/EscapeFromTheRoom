extends TileMapLayer
@onready var k4 = $"../wardrobe/k4"
@onready var letter2  = $"../wardrobe/page3"
@onready var k5 = $"../lamp_area/KeyboardLettersandSymbolsEzgif_comCrop"
var is_on_area = false
var is_lamp_area = false
@onready var lamp = $"../lamp_area/Lamp"
var switch = "off"
var press_count = 0
func _process(delta: float) -> void:
	if is_on_area:
		if Input.is_action_pressed("E"):
			letter2.show()
	else:
		letter2.hide()
	
	if is_lamp_area:
		if Input.is_action_just_pressed("E") :
			if switch == "off" :		
				switch = "on"
				lamp.show()	
			elif switch == "on" :		
				switch = "off"
				lamp.hide()
	
func _on_wardrobe_body_entered(body: Node2D) -> void:
	if body.name == 'player':
		k4.show()
		is_on_area = true

func _on_wardrobe_body_exited(body: Node2D) -> void:
	if body.name == 'player':
		k4.hide()
		is_on_area = false


func _on_lamp_area_body_entered(body: Node2D) -> void:
	if body.name == 'player':
		k5.show()
		is_lamp_area = true


func _on_lamp_area_body_exited(body: Node2D) -> void:
	if body.name == 'player':
		k5.hide()
		
