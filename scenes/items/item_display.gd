class_name ItemDisplay
extends TextureRect

@export var item: Item:
	set(x):
		item = x
		if is_node_ready():
			_change_texture()


func _ready() -> void:
	_change_texture()


func _change_texture() -> void:
	if item == null:
		$Sprite2D.texture = null
	else:
		$Sprite2D.texture = item.texture
