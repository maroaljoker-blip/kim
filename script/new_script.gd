extends CharacterBody2D

const SPEED = 250
const JUMP_VELOCITY = -350.0

@onready var sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Apply gravity when not on floor
	if not is_on_floor():
		velocity.y += get_gravity().y * delta

	# Get horizontal input
	var direction := Input.get_axis("move_left", "move_right")

	# Flip sprite based on direction
	if direction > 0:
		sprite.flip_h = false
	elif direction < 0:
		sprite.flip_h = true

	# Play correct animation
	if is_on_floor():
		if direction == 0:
			sprite.play("default")  # idle animation
		else:
			sprite.play("run")
	else:
		sprite.play("jump")  # if you have a jump/fall animation

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Apply movement
	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
