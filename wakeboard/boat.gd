extends CharacterBody3D

@export var speed := 8.0
@export var turn_speed := 60.0  # degrees per second

func _physics_process(delta):
	var input_dir := Vector3.ZERO

	if Input.is_action_pressed("accelerate"):
		input_dir.z -= 1
	if Input.is_action_pressed("decelerate"):
		input_dir.z += 1
	if Input.is_action_pressed("move_left"):
		rotation_degrees.y -= turn_speed * delta
	if Input.is_action_pressed("move_right"):
		rotation_degrees.y += turn_speed * delta

	velocity = transform.basis * input_dir * speed
	move_and_slide()
