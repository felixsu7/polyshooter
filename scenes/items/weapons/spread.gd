class_name SpreadItemWeapon
extends ItemWeapon

@export var spread_angle: float
@export var amount_per_shot: int


func summon_bullet(
	wielder: LivingCharacter, where: Vector2, rotation: float, bullet_type: BulletType
) -> void:
	for i in range(amount_per_shot):
		var random_rotation := randf_range(rotation - spread_angle, rotation + spread_angle)
		SignalBus.bullet_shot.emit(wielder, where, random_rotation, bullet_type)
