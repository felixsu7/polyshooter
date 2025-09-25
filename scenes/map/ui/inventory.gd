class_name InventoryUI
extends Control

@export var item_displays: Array[ItemDisplay]


func update_inventory(inventory: Inventory, page: int) -> void:
	for d in item_displays:
		d.item = null

	if inventory == null:
		return

	var i: int
	for display in item_displays:
		var inv_index := i + item_displays.size() * page
		if inv_index >= inventory.items.size():
			break

		display.item = inventory.items[inv_index]
		i += 1
