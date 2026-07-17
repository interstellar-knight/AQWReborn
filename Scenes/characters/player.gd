extends CharacterBody2D

const SPEED = 250.0

func _physics_process(_delta):
	var direction = Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		direction.x += 10
		print("Right key pressed")

	if Input.is_action_pressed("ui_left"):
		direction.x -= 10
		print("Left key pressed")

	if Input.is_action_pressed("ui_down"):
		direction.y += 10
		print("Down key pressed")

	if Input.is_action_pressed("ui_up"):
		direction.y -= 10
		print("Up key pressed")

	velocity = direction.normalized() * SPEED
	move_and_slide()
