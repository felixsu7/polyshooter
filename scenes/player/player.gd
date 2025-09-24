class_name Player
extends LivingCharacter

signal shoot_bullet(pos: Vector2, rotation: float, type: Bullet.Type)

@export var dash_curve: Curve
@export var dash_curve_duration: float

var dash_curve_x: float
var rotation_lock: bool

@onready var dash_curve_duration_inverse = 1 / dash_curve_duration

@onready var barrel: Marker2D = $Barrel
@onready var shoot_cooldown: Timer = $ShootCooldown
@onready var collision_shape: CollisionPolygon2D = $CollisionShape2D
@onready var invulnerability_period: Timer = $InvulnerabilityPeriod
@onready var sprite: Sprite2D = $Sprite2D


func _physics_process(delta: float) -> void:
	# FIXME if cursor is on the player, weird movements happens
	# second condition seems to kinda fix this
	if not rotation_lock and (global_position - get_global_mouse_position()).length() > 15:
		rotation = Utils.lerped_look_at(
			global_position, rotation, get_global_mouse_position(), 0.25
		)

	var control_direction = (
		Input.get_vector("move_left", "move_right", "move_up", "move_down").normalized()
	)

	if dash_curve_x != 0.0:
		dash_curve_x += delta * dash_curve_duration_inverse

	if Input.is_action_just_pressed("dash") and dash_curve_x == 0.0:
		dash_curve_x += delta * dash_curve_duration_inverse
		rotation_lock = true

	var dash_velocity = 1.0 + dash_curve.sample(dash_curve_x * dash_curve_duration)

	if dash_curve_x >= dash_curve.max_value:
		dash_curve_x = 0.0
		rotation_lock = false

	velocity = movement_speed * control_direction * delta
	velocity *= dash_velocity
	move_and_slide()

	if Input.is_action_pressed("shoot_bullet") and shoot_cooldown.is_stopped():
		shoot_bullet.emit(barrel.global_position, rotation, Bullet.Type.NORMAL)
		shoot_cooldown.start()


func _on_damage_dealt(info: Damage.Info) -> void:
	if not invulnerability_period.is_stopped():
		return

	super(info)

	if info.target != self:
		return

	invulnerability_period.start()
	sprite.self_modulate.a = 0.5


func _on_invulnerability_period_timeout() -> void:
	sprite.self_modulate.a = 1.0
