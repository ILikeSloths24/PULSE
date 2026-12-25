extends Node3D
var health: int = 100
var score: int = 0
@export var obstacle_scene: PackedScene
@export var block_scene: PackedScene
var obstacle_timer: float = 0.0
@export var obstacle_spawn_interval: float = 3.0
@onready var music_player: AudioStreamPlayer = $music_player

var audio_analyser = preload("res://scenes+scripts/audio_analyser.gd").new()

func _ready() -> void:
	randomize()

	if SongManager.selected_song != null:
		music_player.stream = SongManager.selected_song
		music_player.play()
	update_hud()
	audio_analyser.setup()
func take_damage(amount: int) -> void:
	health -= amount
	health = max(health, 0)
	update_hud()

	if health <= 0:
		game_over()
func _process(delta: float) -> void:
	obstacle_timer += delta

	if obstacle_timer >= obstacle_spawn_interval:
		spawn_obstacle()
		obstacle_timer = 0.0
	if not music_player.playing:
		return

	if audio_analyser.detect_beat(delta):
		spawn_block()

func spawn_block() -> void:
	if block_scene == null:
		return

	var block = block_scene.instantiate()
	var lane = randi_range(0, 2)
	block.position = Vector3((lane - 1) * 2.5, 1.5, -15)
	add_child(block)
	block.missed.connect(func():
		take_damage(5)
	)

func spawn_obstacle() -> void:
	if obstacle_scene == null:
		return

	var obstacle = obstacle_scene.instantiate()
	var type = randi_range(0, 2)
	obstacle.obstacle_type = type

	var lane = randi_range(0, 2) if type == 2 else 1
	obstacle.position = Vector3((lane - 1) * 2.5, 0, -15)
	add_child(obstacle)
	obstacle.hit_player.connect(func():
		take_damage(25)
	)
func update_hud() -> void:
	$HUD/UI/scorelabel.text = "SCORE: " + str(score)
	$HUD/UI/healthlabel.text = "HEALTH: " + str(health)
func game_over() -> void:
	music_player.stop()
	get_tree().paused = true
	print("GAME OVER")
