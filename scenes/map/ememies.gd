extends Node

signal ai_process(player_pos: Vector2)

const EmemySlimeScene := preload("res://scenes/ememy/ememy.tscn")

@export var default_max_health: int
@export var default_speed: float
@export var default_scale: float
@export var default_damage: int
@export var default_max_health_max_multiplier: float
@export var default_speed_max_multiplier: float
@export var default_scale_max_multiplier: float
@export var default_damage_max_multiplier: float

@onready var player: Player = $"../Player"
@onready var mob_spawn_location: PathFollow2D = $"./MobSpawner/MobSpawnLocation"


func _physics_process(delta: float) -> void:
	if player != null:
		ai_process.emit(player.global_position)


func _on_child_entered_tree(node: Node) -> void:
	if node.is_in_group("ememy"):
		ai_process.connect(node._on_ai_update)


func _on_spawn_timer_timeout() -> void:
	var ememy := EmemySlimeScene.instantiate() as EmemySlime
	mob_spawn_location.progress_ratio = randf()

	ememy.position = mob_spawn_location.global_position
	ememy.max_health = default_max_health * randf_range(1.0, default_max_health_max_multiplier)
	ememy.movement_speed = default_speed * randf_range(1.0, default_speed_max_multiplier)
	ememy.scale = (
		Vector2(default_scale, default_scale) * randf_range(1.0, default_scale_max_multiplier)
	)
	ememy.attack_stat = int(default_damage * randf_range(1.0, default_damage_max_multiplier))

	add_child(ememy)
