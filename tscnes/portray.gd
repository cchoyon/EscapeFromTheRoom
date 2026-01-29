extends TileMapLayer


@onready var behind_portrait  = $"../Area2D/behind_portrait"
var is_on_area = false
@onready var k5 = $"../Area2D/k5"
func _process(delta: float) -> void:
	if is_on_area:
		if Input.is_action_pressed("E"):
			behind_portrait.show()
	else:
		behind_portrait.hide()
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == 'player':
		k5.show()
		is_on_area = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == 'player':
		k5.hide()
		is_on_area = false
