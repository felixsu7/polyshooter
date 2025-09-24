extends Node

@export var camera_shake_strength_scaler: float
var camera_shake_strength: float

@onready var camera: Camera2D = $Camera2D
@onready var player: Player = $Player
@onready var remote_transform: RemoteTransform2D = $Player/RemoteTransform2D
@onready var game_ui: GameUI = $GameUI


func _ready() -> void:
	game_ui.update_player_healthbar(player.max_health, player.health)
	Damage.damage_dealt.connect(_on_damage_dealt)


func _on_damage_dealt(info: Damage.Info) -> void:
	if info.target is not Player:
		return

	game_ui.update_player_healthbar(player.max_health, player.health)
	camera_shake_strength = info.amount * camera_shake_strength_scaler
	camera.shake(10, 0.2)


func _on_camera_shake_timer_timeout() -> void:
	camera.position = Vector2(0.0, 0.0)
