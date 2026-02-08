extends CharacterBody2D

@export var speed: float = 240.0
@export var jump_velocity: float = -450.0
@export var gravity: float = 1200.0

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		# prevents tiny downward drift on slopes/edges
		velocity.y = min(velocity.y, 0.0)

	# Left/Right
	var dir := Input.get_axis("move_left", "move_right")
	velocity.x = dir * speed

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	move_and_slide()
