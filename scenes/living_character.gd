class_name LivingCharacter
extends CharacterBody2D

@export var max_health: int
@export var attack_stat: int
@export var defense_stat: int
@export var movement_speed: int

var health: int


func _ready() -> void:
	health = max_health
	Damage.damage_dealt.connect(_on_damage_dealt)


func calculate_damage(info: Damage.Info) -> int:
	return clampi(info.amount - defense_stat, 0, INF)


func _on_damage_dealt(info: Damage.Info) -> void:
	if info.target != self:
		return

	var calculated_damage = calculate_damage(info)
	health -= calculated_damage
	Damage.damage_taken.emit(calculated_damage, info)

	if health <= 0:
		die(info)


func die(from: Damage.Info) -> void:
	Damage.character_died.emit(self, from)
	queue_free()
