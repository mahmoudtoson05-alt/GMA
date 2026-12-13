extends KinematicBody

var speed = 15
var jump_force = 12
var gravity = 25
var velocity = Vector3.ZERO
var ground_y = 1.5

func _physics_process(delta):
	var direction = Vector3.ZERO
	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.z += 1
	if Input.is_action_pressed("ui_up"):
		direction.z -= 1

	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	velocity.y -= gravity * delta

	if (Input.is_key_pressed(KEY_SPACE) or Input.is_action_pressed("ui_accept")) and translation.y <= ground_y + 0.1:
		velocity.y = jump_force

	velocity = move_and_slide(velocity, Vector3.UP)

	if translation.y < ground_y:
		translation.y = ground_y
		velocity.y = 0
