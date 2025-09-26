class_name ItemDisplay
extends TextureButton

@export var selected_texture: Texture2D
@export var unselected_texture: Texture2D
@export var holding_item: Item
@export var selected: bool


func _ready() -> void:
	SignalBus.item_display_pressed.connect(_on_item_display_pressed)


func _on_item_display_pressed(what: ItemDisplay, item: Item) -> void:
	if what == self:
		assert(item == holding_item)
		selected = true
	else:
		selected = false

	update_item(holding_item, selected)


func update_item(item: Item, selected: bool) -> void:
	holding_item = item
	if selected:
		texture_normal = selected_texture
	else:
		texture_normal = unselected_texture

	if item == null:
		$Sprite2D.texture = null
	else:
		$Sprite2D.texture = item.texture


func _on_pressed() -> void:
	SignalBus.item_display_pressed.emit(self, holding_item)
