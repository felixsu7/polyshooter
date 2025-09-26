class_name EmemySlime
extends LivingCharacter

var direction: Vector2

@onready var area: Area2D = $Area2D
@onready var collision_recheck_timer: Timer = $CollisionRecheckTimer
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var before_active_timer: Timer = $BeforeActiveTimer
@onready var hurt_timer: Timer = $HurtTimer
@onready var before_actual_death_timer: Timer = $BeforeActualDeathTimer


func _ready() -> void:
	super()
	SignalBus.ai_directive_given.connect(_on_ai_directive_given)


func _physics_process(delta: float) -> void:
	if not before_active_timer.is_stopped() or currently_dying:
		return

	if hurt_timer.is_stopped():
		animated_sprite.play("idle")

	velocity = direction * movement_speed * delta
	move_and_slide()


func _on_ai_directive_given(player_pos: Vector2) -> void:
	if not before_active_timer.is_stopped() or currently_dying:
		return

	direction = global_position.direction_to(player_pos)

	if direction.x < 0:
		animated_sprite.flip_h = true
	else:
		animated_sprite.flip_h = false


func _on_collision_recheck_timer_timeout() -> void:
	if not before_active_timer.is_stopped() or currently_dying:
		return

	if area.has_overlapping_bodies():
		for body in area.get_overlapping_bodies():
			if body is Player:
				_on_area_2d_body_entered(body)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if not before_active_timer.is_stopped() or currently_dying:
		return

	if body is Player:
		var info := Damage.Info.new()
		info.dealer = self
		info.target = body
		info.amount = attack_stat
		info.type = Damage.Type.PHYSICAL

		SignalBus.damage_dealt.emit(info)
		collision_recheck_timer.start()


func _on_damage_taken(amount: int, original: Damage.Info) -> void:
	if self != original.target or currently_dying:
		return

	if not hurt_timer.is_stopped():
		return

	hurt_timer.start()
	animated_sprite.play("hurt")


func die(from: Damage.Info) -> void:
	if currently_dying:
		return
	currently_dying = true

	animated_sprite.play("death")
	before_actual_death_timer.start()
	await before_actual_death_timer.timeout
	super(from)
