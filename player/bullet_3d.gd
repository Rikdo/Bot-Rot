extends Area3D

const SPEED:float = 20.0
const RANGE:float = 40.0

var travelled_dist:float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += -transform.basis.z * SPEED * delta
	travelled_dist += SPEED * delta
	if travelled_dist > RANGE:
		queue_free()
	pass



func _on_body_entered(body: Node3D) -> void:
	queue_free()
	if body.has_method("take_dmg"):
		body.take_dmg()
