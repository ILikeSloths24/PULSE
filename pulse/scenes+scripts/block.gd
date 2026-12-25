extends Area3D
@export var broken_block_scene: PackedScene
@export var speed: float = 8.0
signal missed

func _process(delta: float) -> void:
	position.z += speed * delta

	if position.z >= 2.0:
		missed.emit()
		queue_free()

func break_block() -> void:
	var broken = broken_block_scene.instantiate()
	get_parent().add_child(broken)
	broken.global_position = global_position
	queue_free()
	get_tree().current_scene.score += 100
	get_tree().current_scene.update_hud()
