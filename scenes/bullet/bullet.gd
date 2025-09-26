class_name Bullet
extends Area2D

const SelfScene: PackedScene = preload("./bullet.tscn")

@export var type: BulletType
var speed: int
var damage_amount: int
var shooter: LivingCharacter
var damage_type: Damage.Type

@onready var inactivity: Timer = $Inactivity
@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D


static func summon(
	type: BulletType, where: Vector2, rotation: float, shooter: LivingCharacter
) -> Bullet:
	var bullet := SelfScene.instantiate()

	bullet.type = type
	bullet.global_position = where
	bullet.rotation = rotation
	bullet.shooter = shooter

	return bullet


func _ready() -> void:
	speed = type.base_speed
	damage_amount = type.base_damage
	sprite.texture = type.texture
	sprite.scale = type.texture_scale
	sprite.self_modulate = type.self_modulate
	collision_shape.shape = type.collision_shape
	inactivity.wait_time = type.auto_disappear_period
	inactivity.start()
	damage_type = type.damage_type


func _physics_process(delta: float) -> void:
	position += Vector2.from_angle(rotation) * speed * delta

	for body in get_overlapping_bodies():
		if body.is_in_group("ememy"):
			_hit_character(body)
		else:
			_disappear()


func _on_inactivity_timeout() -> void:
	_disappear()


func _hit_character(who: LivingCharacter) -> void:
	var info := Damage.Info.new()
	info.amount = damage_amount
	info.dealer = shooter
	info.target = who
	info.type = damage_type
	info.through = self
	SignalBus.damage_dealt.emit(info)
	_disappear()


func _disappear() -> void:
	queue_free()
