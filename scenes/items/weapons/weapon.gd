class_name ItemWeapon
extends Item

@export var base_bullet_type: BulletType
@export var fire_rate: float
@export var damage_modifer: int
@export var speed_modifer: int

var bullet_type: BulletType
var _last_fired: float


func fire(where: Vector2, rotation: float, wielder: LivingCharacter) -> bool:
	var current_tick := Engine.get_physics_frames()
	if current_tick < _last_fired + Engine.physics_ticks_per_second * (1 / fire_rate):
		return false

	bullet_type = base_bullet_type
	if damage_modifer != 0 or speed_modifer != 0:
		bullet_type = bullet_type.duplicate()
		bullet_type.base_damage += damage_modifer
		bullet_type.base_speed += speed_modifer

	summon_bullet(wielder, where, rotation, bullet_type)
	_last_fired = current_tick
	return true


func summon_bullet(
	wielder: LivingCharacter, where: Vector2, rotation: float, bullet_type: BulletType
) -> void:
	SignalBus.bullet_shot.emit(wielder, where, rotation, bullet_type)
