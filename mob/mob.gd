extends RigidBody3D

var speed: float = randf_range(2.0, 4.0)

@onready var bat_model: Node3D = %bat_model

@onready var player: CharacterBody3D = get_node("/root/Level 01/Player")

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	direction.y = 0.0
	linear_velocity = direction * speed

func take_dmg() -> void:
	bat_model.hurt()
