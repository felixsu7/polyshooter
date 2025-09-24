class_name Bullet
extends Area2D

enum Type {
	NORMAL,
}

var speed: int
var shooter: LivingCharacter
var damage_type: Damage.Type
var damage_amount: int

@onready var inactivity: Timer = $Inactivity


func _physics_process(delta: float) -> void:
	position += Vector2.from_angle(rotation) * speed * delta
	if has_overlapping_areas():
		for area in get_overlapping_areas():
			if area.owner.is_in_group("ememy"):
				var info := Damage.Info.new()
				info.amount = damage_amount
				info.dealer = shooter
				info.target = area.owner
				info.type = damage_type
				info.through = self

				Damage.damage_dealt.emit(info)
				queue_free()
				return

	if has_overlapping_bodies():
		for body in get_overlapping_bodies():
			if body is not Player:
				queue_free()


func _on_inactivity_timeout() -> void:
	queue_free()
