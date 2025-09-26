class_name BulletType
extends Resource

@export var base_damage: int
@export var base_speed: int
@export var damage_type: Damage.Type
@export var texture: Texture
@export var texture_scale: Vector2 = Vector2(0.25, 0.25)
@export var self_modulate: Color = Color.WHITE
@export var collision_shape: Shape2D
@export var auto_disappear_period: float = 5.0
