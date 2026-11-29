extends CharacterBody3D

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED) #Hides the mouse on game start


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion: #Ties camera to mouse motion
		rotation_degrees.y -= event.relative.x * 0.5
		$Camera3D.rotation_degrees.x -= event.relative.y * 0.2
		$Camera3D.rotation_degrees.x = clamp(
			$Camera3D.rotation_degrees.x, -70.0, 70.0
		)
	elif event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE) #Hides the mouse on game start
		
const SPEED: float = 5.0
const JUMP_VELOCITY: float = 4.5
const SPRINT_SPEED: float = 1.4
var speed_mod: float = 1.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if Input.is_action_pressed("sprint"):
		speed_mod = SPRINT_SPEED
	else: 
		speed_mod = 1.0

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_fwd", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED * speed_mod
		velocity.z = direction.z * SPEED * speed_mod
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * speed_mod)
		velocity.z = move_toward(velocity.z, 0, SPEED * speed_mod)

	move_and_slide()
	
	if Input.is_action_pressed("shoot") and %Timer.is_stopped():
		shoot_bullet()

func shoot_bullet() -> void:
	const BULLET_3D = preload("uid://ck7peg4jvoj8r")
	var new_bullet = BULLET_3D.instantiate()
	%Marker3D.add_child(new_bullet)
	new_bullet.global_transform = %Marker3D.global_transform
	%Timer.start()
