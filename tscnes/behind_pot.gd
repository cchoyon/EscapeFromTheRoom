extends TileMapLayer



@onready var k2 = $"../flower_pot/k2"
@onready var letter  = $"../flower_pot/CanvasLayer"
var is_on_area = false
func _process(delta: float) -> void:
	if is_on_area:
		if Input.is_action_just_pressed("E"):
				
			letter.show()

	else:
		letter.hide()
func _on_flower_pot_body_entered(body: Node2D) -> void:
	if body.name == 'player':
		k2.show()
		is_on_area = true



func _on_flower_pot_body_exited(body: Node2D) -> void:
	if body.name == 'player':
		k2.hide()
		is_on_area = false
		
