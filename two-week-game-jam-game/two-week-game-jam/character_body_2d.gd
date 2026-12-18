extends CharacterBody2D

@export var Max_Speed := 200.0
@export var Gravity := 980.0
@export var Jump_Force := 600.0

var gravity_multiplier = 1.0

var facing_direction := 1.0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += Gravity * gravity_multiplier * delta

	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = -Jump_Force

	var direction := Input.get_axis("Left", "Right")

	if direction != 0:
		velocity.x = direction * Max_Speed
		facing_direction = direction
	else:
		velocity.x = move_toward(velocity.x, 0, Max_Speed)

	if not is_on_floor():
		if facing_direction > 0:
			$AnimatedSprite2D.play("Jump_Right")
		else:
			$AnimatedSprite2D.play("Jump_Left")

	elif direction != 0:
		if direction > 0:
			$AnimatedSprite2D.play("Right")
		else:
			$AnimatedSprite2D.play("Left")

	else:
		if facing_direction > 0:
			$AnimatedSprite2D.play("idle_right")
		else:
			$AnimatedSprite2D.play("idle_left")

	move_and_slide()

func speed_upgrade():
	Max_Speed += 200.0
	
func jump_upgrade():
	Jump_Force += 100.0
	
func gravity_upgrade():
	gravity_multiplier *= 0.5
