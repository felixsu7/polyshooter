extends Node


func _ready() -> void:
	SignalBus.damage_taken.connect(_on_damage_taken)


func summon_damage_popup(pos: Vector2, amount: int) -> void:
	add_child(TextPopup.summon(pos, "-%s" % amount, Color.RED))


func _on_damage_taken(amount: int, info: Damage.Info) -> void:
	summon_damage_popup(info.target.position, amount)
