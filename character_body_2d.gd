extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -400.0
var direction = 1
var vertical_direction = 1

var last_direction = "down"

@onready var sprite = $AnimatedSprite2D
func _ready() -> void:
	if GlobalScript.back_to_game:
		position = GlobalScript.player_last_direction
func _physics_process(delta: float) -> void:

	var player_pos = $".".position
	GlobalScript.player_last_direction = player_pos
	var direction_x = 0
	var direction_y = 0
	
	if Input.is_action_pressed("S"):
		direction_y = 1	
		last_direction = "down"
		
	if Input.is_action_pressed("W"):
		direction_y= -1
		last_direction = "up"		
			
	if Input.is_action_pressed("A"):
		direction_x = -1	
		last_direction = "left"
		
	if Input.is_action_pressed("D"):
		direction_x = 1
		last_direction = "right"
		
	var movement = Vector2(direction_x,direction_y)
	
	if movement.length() >0:
		movement = movement.normalized()
		velocity = movement * SPEED
	else:
		velocity = Vector2.ZERO
	
	if movement.length() > 0 :
		if abs(direction_x) > abs(direction_y):
			sprite.play("right")
			sprite.flip_h = (direction_x < 0)
			last_direction = "left" if (direction_x < 0 ) else "right"
		else:
			
			if direction_y < 0:
				sprite.play("backward")
				last_direction = "up"
				
			else:
				
				sprite.play("forward")
				last_direction = "down"
	else:
		if last_direction == "left":
			sprite.play("idle_right")
			sprite.flip_h = true
		elif last_direction == "right":
			sprite.play("idle_right")
			sprite.flip_h = false
		elif last_direction =="up":
			sprite.play("idle_backward")
		elif last_direction == "down":
			sprite.play("idle")
		
			
	move_and_slide()
