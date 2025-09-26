class_name Player
extends LivingCharacter

@export var dash_curve: Curve
@export var dash_curve_duration: float
@export var default_bullet_type: BulletType

var dash_curve_x: float

@onready var dash_curve_duration_inverse = 1 / dash_curve_duration

@onready var barrel: Marker2D = $Barrel
@onready var shoot_cooldown: Timer = $ShootCooldown
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var invulnerability_period: Timer = $InvulnerabilityPeriod
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var before_actual_death_timer: Timer = $BeforeActualDeathTimer
@onready var barrel_indicator: Sprite2D = $BarrelIndicator


func _physics_process(delta: float) -> void:
	if not before_actual_death_timer.is_stopped():
		return

	var control_direction := (
		Input.get_vector("move_left", "move_right", "move_up", "move_down").normalized()
	)

	if dash_curve_x != 0.0:
		dash_curve_x += delta * dash_curve_duration_inverse

	if Input.is_action_just_pressed("dash") and dash_curve_x == 0.0:
		dash_curve_x += delta * dash_curve_duration_inverse

	var dash_velocity = 1.0 + dash_curve.sample(dash_curve_x * dash_curve_duration)

	if dash_curve_x >= dash_curve.max_value:
		dash_curve_x = 0.0

	velocity = movement_speed * control_direction * delta
	velocity *= dash_velocity
	move_and_slide()

	rotate_barrel(get_global_mouse_position())

	if Input.is_action_pressed("shoot_bullet") and shoot_cooldown.is_stopped():
		SignalBus.bullet_shot.emit(
			self, barrel.global_position, barrel.position.angle(), _get_bullet_type()
		)
		shoot_cooldown.start()

	if not invulnerability_period.is_stopped():
		animated_sprite.play("hurt")
		return

	if control_direction.is_zero_approx():
		animated_sprite.play("idle")
	else:
		if dash_curve_x != 0.0:
			animated_sprite.play("run")
		else:
			animated_sprite.play("walk")

		if control_direction.x != 0.0:
			if control_direction.x < 0.0:
				animated_sprite.flip_h = true
			else:
				animated_sprite.flip_h = false


func rotate_barrel(pointing_to: Vector2) -> void:
	var target_position := barrel.global_position.direction_to(pointing_to) * 10
	barrel.position.x = lerp(barrel.position.x, target_position.x, 0.3)
	barrel.position.y = lerp(barrel.position.y, target_position.y, 0.3)
	barrel_indicator.position = barrel.position
	barrel_indicator.rotation = Utils.lerped_look_at(
		barrel_indicator.global_position, barrel_indicator.rotation, pointing_to, 0.3
	)


func _get_bullet_type() -> BulletType:
	return default_bullet_type


func _on_damage_dealt(info: Damage.Info) -> void:
	if not invulnerability_period.is_stopped():
		return

	super(info)


func _on_damage_taken(amount: int, original: Damage.Info) -> void:
	if original.target != self or currently_dying:
		return

	invulnerability_period.start()
	animated_sprite.self_modulate.a = 0.5


func _on_invulnerability_period_timeout() -> void:
	animated_sprite.self_modulate.a = 1.0


func die(from: Damage.Info) -> void:
	if currently_dying:
		return

	currently_dying = true
	animated_sprite.play("death")
	before_actual_death_timer.start()
	await before_actual_death_timer.timeout
	super(from)


func _on_mouse_entered() -> void:
	barrel_indicator.visible = false


func _on_mouse_exited() -> void:
	barrel_indicator.visible = true
