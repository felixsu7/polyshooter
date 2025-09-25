extends Node

signal item_picked_up(item: Item)


func _on_child_entered_tree(node: Node) -> void:
	if node is ItemPickup:
		node.item_picked_up.connect(item_picked_up.emit)
