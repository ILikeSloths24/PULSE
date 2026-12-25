extends Node3D

@onready var left_half: MeshInstance3D = $MeshInstance3D
@onready var right_half: MeshInstance3D = $MeshInstance3D2

func _ready() -> void:
	var tween = create_tween()
	tween.set_parallel(true)

	tween.tween_property(left_half, "position", Vector3(-1.2, 0.8, 0), 0.35)
	tween.tween_property(right_half, "position", Vector3(1.2, 0.8, 0), 0.35)

	tween.tween_property(left_half, "position:y", -2.0, 0.7).set_delay(0.35)
	tween.tween_property(right_half, "position:y", -2.0, 0.7).set_delay(0.35)

	tween.tween_property(left_half, "transparency", 1.0, 0.5).set_delay(0.4)
	tween.tween_property(right_half, "transparency", 1.0, 0.5).set_delay(0.4)

	await tween.finished
	queue_free()
