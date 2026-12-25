extends Node3D

func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.has_method("break_block"):
		area.break_block()
