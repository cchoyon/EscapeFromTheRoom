extends TileMapLayer
@onready var k3= $"../floor/k3"
@onready var dummy_letter  = $"../floor/dummy_letter"
var is_on_area = false
func _process(delta: float) -> void:
	if is_on_area:
		if Input.is_action_pressed("E"):
			dummy_letter.show()
	else:
		dummy_letter.hide()
		
func _on_floor_body_entered(body: Node2D) -> void:
	if body.name == 'player':
		k3.show()
		is_on_area = true

func _on_floor_body_exited(body: Node2D) -> void:
	if body.name == 'player':
		k3.hide()
		is_on_area = false
