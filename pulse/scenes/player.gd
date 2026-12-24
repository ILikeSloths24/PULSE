extends CharacterBody3D

@export var lane_distance: float = 2.5
@export var lane_switch_speed: float = 12.0
@export var mouse_sensitivity: float = 0.002

var current_lane: int = 1
var camera_pitch: float = 0.0

@onready var head: Node3D = $head


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		head.rotation.y -= event.relative.x * mouse_sensitivity

		camera_pitch -= event.relative.y * mouse_sensitivity
		camera_pitch = clamp(camera_pitch, deg_to_rad(-80), deg_to_rad(80))

		head.rotation.x = camera_pitch

	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _physics_process(delta: float) -> void:
	handle_lane_input(delta)

	velocity = Vector3.ZERO
	move_and_slide()


func handle_lane_input(delta: float) -> void:
	if Input.is_action_just_pressed("move_left"):
		current_lane = max(current_lane - 1, 0)

	if Input.is_action_just_pressed("move_right"):
		current_lane = min(current_lane + 1, 2)

	var target_x = (current_lane - 1) * lane_distance

	position.x = move_toward(
		position.x,
		target_x,
		lane_switch_speed * delta
	)
