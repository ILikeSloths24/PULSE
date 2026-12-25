extends CharacterBody3D

@export var lane_distance: float = 2.5
@export var lane_switch_speed: float = 12.0
@export var mouse_sensitivity: float = 0.002
@export var blade_sensitivity: float = 0.008
@export var blade_limit: Vector2 = Vector2(0.8, 0.5)

@export var jump_velocity: float = 7.0
@export var gravity: float = 20.0
@export var crouch_height: float = 1.2

var current_lane: int = 1
var camera_pitch: float = 0.0
var is_crouching: bool = false

var standing_height: float = 2.0
var original_collision_y: float
var original_head_y: float

@onready var blade: Node3D = $head/Camera3D/blade
@onready var head: Node3D = $head
@onready var player_collision: CollisionShape3D = $CollisionShape3D

var capsule: CapsuleShape3D


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	capsule = player_collision.shape.duplicate()
	player_collision.shape = capsule

	standing_height = capsule.height
	original_collision_y = player_collision.position.y
	original_head_y = head.position.y


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		blade.position.x += event.relative.x * blade_sensitivity
		blade.position.y -= event.relative.y * blade_sensitivity

		blade.position.x = clamp(blade.position.x, -blade_limit.x, blade_limit.x)
		blade.position.y = clamp(blade.position.y, -blade_limit.y, blade_limit.y)

		head.rotation.y -= event.relative.x * mouse_sensitivity

		camera_pitch -= event.relative.y * mouse_sensitivity
		camera_pitch = clamp(camera_pitch, deg_to_rad(-80), deg_to_rad(80))

		head.rotation.x = camera_pitch

	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _physics_process(delta: float) -> void:
	handle_lane_input(delta)
	handle_jump(delta)
	handle_crouch()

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


func handle_jump(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		if velocity.y < 0:
			velocity.y = 0

		if Input.is_action_just_pressed("jump") and not is_crouching:
			velocity.y = jump_velocity


func handle_crouch() -> void:
	is_crouching = Input.is_action_pressed("crouch")

	var target_height = crouch_height if is_crouching else standing_height

	capsule.height = target_height

	player_collision.position.y = original_collision_y - (standing_height - target_height) / 2.0

	head.position.y = original_head_y - (standing_height - target_height) / 2.0
