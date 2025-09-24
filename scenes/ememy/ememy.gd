class_name Ememy
extends LivingCharacter

@onready var area: Area2D = $Area2D
@onready var collision_recheck_timer: Timer = $CollisionRecheckTimer


func _physics_process(delta: float) -> void:
	velocity = Vector2.from_angle(rotation) * movement_speed * delta
	move_and_slide()


func _on_ai_update(player_pos: Vector2) -> void:
	rotation = Utils.lerped_look_at(global_position, rotation, player_pos, 1.0)


func _on_collision_recheck_timer_timeout() -> void:
	if area.has_overlapping_bodies():
		for body in area.get_overlapping_bodies():
			if body is Player:
				_on_area_2d_body_entered(body)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		var info := Damage.Info.new()
		info.dealer = self
		info.target = body
		info.amount = attack_stat
		info.type = Damage.Type.PHYSICAL

		Damage.damage_dealt.emit(info)
		collision_recheck_timer.start()
