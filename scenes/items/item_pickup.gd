class_name ItemPickup
extends Area2D

@export var _current_item: Item
@export var one_shot: bool


func _ready() -> void:
	update_item(_current_item)


func update_item(item: Item) -> void:
	_current_item = item
	if item == null:
		$Sprite2D.texture = null
	else:
		$Sprite2D.texture = item.texture


func _on_body_entered(body: Node2D) -> void:
	if _current_item != null and body is Player:
		SignalBus.item_obtained.emit(_current_item, self)
		update_item(null)
		if one_shot:
			queue_free()
