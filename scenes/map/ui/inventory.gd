class_name InventoryUI
extends Control

@export var item_displays: Array[ItemDisplay]
@export var tracking_inventory: Inventory
@export var inventory_page: int

@onready var left_arrow: TextureButton = $NinePatchRect/LeftArrow
@onready var right_arrow: TextureButton = $NinePatchRect/RightArrow


func _ready() -> void:
	SignalBus.item_obtained.connect(_on_item_obtained)


func _on_item_obtained(what: Item, through: Node) -> void:
	_update()


func get_selected_items() -> Array[Item]:
	return (
		(
			item_displays
			. filter(func(x: ItemDisplay): return x.selected)
			. map(func(x: ItemDisplay): return x.holding_item)
		)
		as Array[Item]
	)


func _update() -> void:
	for display in item_displays:
		display.update_item(null, display.selected)

	if tracking_inventory == null:
		return

	var i: int
	for display in item_displays:
		var inv_index := i + item_displays.size() * inventory_page
		if inv_index >= tracking_inventory.items.size():
			break

		display.update_item(tracking_inventory.items[inv_index], false)
		i += 1

	left_arrow.visible = inventory_page > 0
	right_arrow.visible = inventory_page < tracking_inventory.items.size() / item_displays.size()


func _on_left_arrow_pressed() -> void:
	inventory_page -= 1
	inventory_page = clampi(
		inventory_page, 0, floori(tracking_inventory.items.size() as float / item_displays.size())
	)
	_update()


func _on_right_arrow_pressed() -> void:
	inventory_page += 1
	inventory_page = clampi(
		inventory_page, 0, floori(tracking_inventory.items.size() as float / item_displays.size())
	)
	_update()
