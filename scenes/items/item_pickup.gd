class_name ItemPickup
extends Area2D

signal item_picked_up(item: Item)

@export var item: Item:
	set(i):
		item = i
		if is_node_ready():
			_item_changed()


func _ready() -> void:
	_item_changed()


func _item_changed():
	# TODO FIXME i was lazy
	if item == null:
		$Sprite2D.texture = null
	else:
		$Sprite2D.texture = item.texture


func _on_body_entered(body: Node2D) -> void:
	if item != null and body is Player:
		item_picked_up.emit(item)
		item = null
		_item_changed()
