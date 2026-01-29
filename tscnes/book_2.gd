extends TileMapLayer



@onready var k1= $"../book_area/k1"
@onready var book  = $"../book_area/book"
var is_on_area = false
func _process(delta: float) -> void:
	if is_on_area:
		if Input.is_action_pressed("E"):
			book.show()
	else:
		book.hide()
func _on_book_area_body_entered(body: Node2D) -> void:
	if body.name == 'player':
		k1.show()
		is_on_area = true
func _on_book_area_body_exited(body: Node2D) -> void:
	if body.name == 'player':
		k1.hide()
		is_on_area = false
