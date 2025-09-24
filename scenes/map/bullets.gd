extends Node

@onready var BulletScene: PackedScene = preload("res://scenes/bullet/bullet.tscn")
@onready var player: Player = $"../Player"


func _on_player_shoot_bullet(pos: Vector2, rotation: float, type: Bullet.Type) -> void:
	var bullet := BulletScene.instantiate() as Bullet
	bullet.position = pos
	bullet.rotation = rotation
	bullet.shooter = player

	bullet.damage_amount = player.attack_stat
	bullet.damage_type = Damage.Type.PHYSICAL
	bullet.speed = 500

	add_child(bullet)
