class_name ItemDisplay
extends TextureRect


func update_item(item: Item) -> void:
	if item == null:
		$Sprite2D.texture = null
	else:
		$Sprite2D.texture = item.texture
