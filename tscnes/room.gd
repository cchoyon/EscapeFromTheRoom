extends TileMapLayer




@onready var key = $"../door_area/KeyboardLettersandSymbolsEzgif_comCrop"
# Called every frame. 'delta' is the elapsed time since the previous frame.
var is_on_area = false
@onready var sprite =$"../AnimatedSprite2D"
@onready var collision = $"../StaticBody2D/CollisionShape2D"
var password_scene = preload("res://tscnes/control.tscn")

func _ready():
	sprite.frame_changed.connect(_on_frame_changed)

func _process(delta: float) -> void:
	if is_on_area:
		if Input.is_action_pressed("E"):
				
			GlobalScript.previous_scene_path = get_tree().current_scene.scene_file_path
			get_tree().change_scene_to_file("res://tscnes/control.tscn")
		if GlobalScript.door_unlocked:
			sprite.play("door")
			GlobalScript.door_unlocked = false
			key.hide()
			
			#door passwrod config
func _on_door_area_body_entered(body: Node2D) -> void:
	if body.name == "player":
		key.show()
		is_on_area = true

func _on_door_area_body_exited(body: Node2D) -> void:
	if body.name == "player":
		key.hide()
		is_on_area = false
		

func _on_frame_changed():
	var f = sprite.frame
	if f == 2:
		collision.disabled = true
		


func _on_winning_area_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_tree().change_scene_to_file("res://tscnes/winning.tscn")
