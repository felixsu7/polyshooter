extends Node


func _ready() -> void:
	SignalBus.bullet_shot.connect(_on_bullet_shot)


func _on_bullet_shot(who: LivingCharacter, pos: Vector2, rotation: float, type: BulletType) -> void:
	add_child(Bullet.summon(type, pos, rotation, who))
