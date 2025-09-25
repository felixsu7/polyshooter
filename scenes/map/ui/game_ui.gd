class_name GameUI
extends CanvasLayer

@onready var player_healthbar: ProgressBar = $PlayerHealthbar
@onready var lost_screen: AspectRatioContainer = $LostScreen
@onready var coins_label: Label = $CoinsLabel
@onready var experience_bar: ProgressBar = $ExperienceBar
@onready var level_label: Label = $ExperienceBar/LevelLabel
@onready var inventory_ui: InventoryUI = $Inventory


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("toggle_inventory"):
		toggle_inventory_screen()


func update_player_healthbar(max_health: int, health: int) -> void:
	player_healthbar.max_value = max_health
	player_healthbar.value = health


func toggle_lost_screen(state: bool) -> void:
	lost_screen.visible = state
	player_healthbar.visible = !state
	coins_label.visible = !state
	experience_bar.visible = !state
	level_label.visible = !state


func update_player_expbar(max_exp: int, exp: int) -> void:
	experience_bar.max_value = max_exp
	experience_bar.value = exp


func update_coins(amount: int) -> void:
	coins_label.text = "Coins: " + str(amount)


func update_level_label(level: int) -> void:
	level_label.text = "Level: " + str(level)


func toggle_inventory_screen() -> void:
	inventory_ui.visible = !inventory_ui.visible


func update_inventory(inventory: Inventory, page: int) -> void:
	inventory_ui.update_inventory(inventory, page)


func _on_try_again_button_pressed() -> void:
	SceneChanger.change_scene(SceneChanger.Scenes.MAP)


func _on_return_main_menu_button_pressed() -> void:
	SceneChanger.change_scene(SceneChanger.Scenes.MAIN_MENU)
