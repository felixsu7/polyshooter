extends Node

const TextPopup: PackedScene = preload("res://scenes/map/ui/text_popup.tscn")

@onready var player: Player = $"../Player"


func _ready() -> void:
	Damage.damage_taken.connect(_on_damage_taken)


func summon_damage_popup(pos: Vector2, amount: int) -> void:
	var popup: Node2D = TextPopup.instantiate()
	# FIXME ???
	popup.get_node("Label").text = "-" + str(amount)
	popup.global_position = pos
	add_child(popup)


func _on_damage_taken(amouunt: int, info: Damage.Info) -> void:
	summon_damage_popup(info.target.position, info.amount)
