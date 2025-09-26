class_name LivingCharacter
extends CharacterBody2D

@export var max_health: int
@export var attack_stat: int
@export var defense_stat: int
@export var movement_speed: int
@export var inventory: Inventory

var health: int
var currently_dying: bool


func _ready() -> void:
	health = max_health
	SignalBus.damage_dealt.connect(_on_damage_dealt)
	SignalBus.damage_taken.connect(_on_damage_taken)


func calculate_damage(info: Damage.Info) -> int:
	return clampi(info.amount - defense_stat, 0, INF)


func _on_damage_dealt(info: Damage.Info) -> void:
	if info.target != self:
		return

	if currently_dying:
		return

	var calculated_damage = calculate_damage(info)
	health -= calculated_damage
	SignalBus.damage_taken.emit(calculated_damage, info)

	if health <= 0:
		die(info)


func _on_damage_taken(amount: int, original: Damage.Info) -> void:
	pass


func die(from: Damage.Info) -> void:
	SignalBus.character_died.emit(self, from)
	queue_free()
