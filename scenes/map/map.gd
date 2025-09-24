extends Node

@export var camera_shake_strength_scaler: float
var camera_shake_strength: float

@onready var camera: Camera2D = $Camera2D
@onready var camera_shake_timer: Timer = $Camera2D/CameraShakeTimer
@onready var player: Player = $Player
@onready var remote_transform: RemoteTransform2D = $Player/RemoteTransform2D
@onready var game_ui: GameUI = $GameUI


func _ready() -> void:
	game_ui.update_player_healthbar(player.max_health, player.health)
	Damage.damage_dealt.connect(_on_damage_dealt)


func _process(delta: float) -> void:
	if not camera_shake_timer.is_stopped():
		var random_direction = Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)).normalized()
		camera.position += random_direction * camera_shake_strength * delta


func _on_damage_dealt(info: Damage.Info) -> void:
	if info.target is not Player:
		return
	game_ui.update_player_healthbar(player.max_health, player.health)
	camera_shake_strength = info.amount * camera_shake_strength_scaler
	camera_shake_timer.start()


func _on_camera_shake_timer_timeout() -> void:
	camera.position = Vector2(0.0, 0.0)
