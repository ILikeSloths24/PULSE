extends MeshInstance3D

@export var speed: float = 8.0

func _process(delta: float) -> void:
	position.z += speed * delta
	
	if position.z >=2.0:
		position.z = -15.0
