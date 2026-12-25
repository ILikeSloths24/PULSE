extends Area3D
signal hit_player
enum ObstacleType {
	CROUCH,
	JUMP,
	DODGE
}

@export var speed: float = 8.0
@export var obstacle_type: ObstacleType = ObstacleType.CROUCH

@onready var obstacle_mesh: MeshInstance3D = $MeshInstance3D
@onready var obstacle_collision: CollisionShape3D = $CollisionShape3D
func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		hit_player.emit()
		queue_free()

func _ready() -> void:
	match obstacle_type:
		ObstacleType.CROUCH:
			set_obstacle_shape(
				Vector3(20.0, 0.5, 0.5),
				Vector3(0, 1.75, 0)
			)

		ObstacleType.JUMP:
			set_obstacle_shape(
				Vector3(20.0, 0.5, 0.5),
				Vector3(0, 0.3, 0)
			)

		ObstacleType.DODGE:
			set_obstacle_shape(
				Vector3(2.0, 2.0, 0.5),
				Vector3(0, 1.0, 0)
			)


func set_obstacle_shape(size: Vector3, offset: Vector3) -> void:
	var box_mesh = obstacle_mesh.mesh as BoxMesh
	var box_collision = obstacle_collision.shape as BoxShape3D

	box_mesh.size = size
	obstacle_mesh.position = offset

	box_collision.size = size
	obstacle_collision.position = offset


func _process(delta: float) -> void:
	position.z += speed * delta

	if position.z >= 2.0:
		queue_free()
