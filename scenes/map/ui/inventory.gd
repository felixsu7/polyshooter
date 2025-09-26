class_name InventoryUI
extends Control

@export var item_displays: Array[ItemDisplay]


func get_selected_items() -> Array[Item]:
	return (
		(
			item_displays
			. filter(func(x: ItemDisplay): return x.selected)
			. map(func(x: ItemDisplay): return x.holding_item)
		)
		as Array[Item]
	)


func update_inventory(inventory: Inventory, page: int) -> void:
	for display in item_displays:
		display.update_item(null, display.selected)

	if inventory == null:
		return

	var i: int
	for display in item_displays:
		var inv_index := i + item_displays.size() * page
		if inv_index >= inventory.items.size():
			break

		display.update_item(inventory.items[inv_index], false)
		i += 1
