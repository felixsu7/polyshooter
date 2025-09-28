extends Node

@export var EmemyScene: PackedScene
@export var min_spawn_time: float
@export var max_spawn_time: float
@export var min_health_scaler: float
@export var max_health_scaler: float
@export var min_attack_scaler: float
@export var max_attack_scaler: float
@export var min_defense_scaler: float
@export var max_defense_scaler: float
@export var min_scale_scaler: float
@export var max_scale_scaler: float
@export var min_speed_scaler: float
@export var max_speed_scaler: float

@onready var player: Player = $"../Player"
@onready var mob_spawn_location: PathFollow2D = $"./MobSpawner/MobSpawnLocation"
@onready var spawn_timer: Timer = $SpawnTimer


func _ready() -> void:
	SignalBus.character_died.connect(_on_character_died)


func _on_character_died(who: LivingCharacter, from: Damage.Info) -> void:
	if who is not Player:
		return
	spawn_timer.stop()


func _physics_process(delta: float) -> void:
	if player != null:
		SignalBus.ai_directive_given.emit(player.global_position)


func _on_spawn_timer_timeout() -> void:
	var ememy := EmemyScene.instantiate() as LivingCharacter
	mob_spawn_location.progress_ratio = randf()
	add_child(spawn_ememy(EmemyScene, mob_spawn_location.global_position))
	spawn_timer.wait_time = randf_range(min_spawn_time, max_spawn_time)
	spawn_timer.start()


func spawn_ememy(scene: PackedScene, where: Vector2) -> LivingCharacter:
	var ememy := scene.instantiate() as LivingCharacter
	ememy.global_position = where
	ememy.max_health *= randf_range(min_health_scaler, max_health_scaler)
	ememy.attack_stat *= randf_range(min_attack_scaler, max_attack_scaler)
	ememy.defense_stat *= randf_range(min_defense_scaler, max_defense_scaler)
	ememy.scale *= randf_range(min_scale_scaler, max_scale_scaler)
	ememy.movement_speed *= randf_range(min_speed_scaler, max_speed_scaler)

	return ememy
