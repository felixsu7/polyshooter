class_name GameUI
extends Control

@export var player_healthbar: ProgressBar
@export var experience_bar: ProgressBar
@export var coins_label: Label
@export var level_label: Label
@export var lost_screen: Control
@export var inventory_ui: InventoryUI
@export var camera_shake_magnitude: float
@export var camera_shake_period: float
@export var camera: Camera2D
@export var player: Player


func _ready() -> void:
	if not player.is_node_ready():
		await player.ready
	_update_player_healthbar(player.max_health, player.health)
	inventory_ui.tracking_inventory = player.inventory
	inventory_ui._update()

	SignalBus.damage_taken.connect(_on_damage_taken)
	SignalBus.character_died.connect(_on_character_died)
	SignalBus.damage_dealt.connect(_on_damage_dealt)
	SignalBus.coins_changed.connect(_on_coins_changed)
	SignalBus.experience_changed.connect(_on_experience_changed)
	SignalBus.level_changed.connect(_on_level_changed)


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("toggle_inventory"):
		_toggle_inventory_screen()
	if Input.is_action_just_pressed("debug_zoom_in"):
		camera.zoom *= 1.1
	if Input.is_action_just_pressed("debug_zoom_out"):
		camera.zoom /= 1.1


func _on_damage_taken(amount: int, original: Damage.Info) -> void:
	if original.target is Player and original.target.health <= 0:
		camera.shake(50, 0.5)


func _on_character_died(who: LivingCharacter, from: Damage.Info) -> void:
	if who is Player:
		_toggle_lost_screen(true)


func _on_damage_dealt(info: Damage.Info) -> void:
	if info.target is not Player:
		return

	_update_player_healthbar(player.max_health, player.health)
	camera.shake(camera_shake_magnitude, camera_shake_period)


func _on_coins_changed(old: int, new: int) -> void:
	_update_coins(new)


func _on_experience_changed(old: int, new: int) -> void:
	update_player_expbar(
		(
			PlayerData.xp_equation(PlayerData.xp_to_level(new))
			- PlayerData.xp_equation(PlayerData.xp_to_level(new) - 1)
		),
		new - PlayerData.xp_equation(PlayerData.xp_to_level(new) - 1)
	)


func _on_level_changed(old: int, new: int) -> void:
	_update_level_label(new)


func _on_try_again_button_pressed() -> void:
	SceneChanger.change_scene(SceneChanger.Scenes.MAP)


func _on_return_main_menu_button_pressed() -> void:
	SceneChanger.change_scene(SceneChanger.Scenes.MAIN_MENU)


func _update_player_healthbar(max_health: int, health: int) -> void:
	player_healthbar.max_value = max_health
	player_healthbar.value = health


func _toggle_lost_screen(state: bool) -> void:
	lost_screen.visible = state
	player_healthbar.visible = !state
	coins_label.visible = !state
	experience_bar.visible = !state
	level_label.visible = !state


func update_player_expbar(max_exp: int, exp: int) -> void:
	experience_bar.max_value = max_exp
	experience_bar.value = exp


func _update_coins(amount: int) -> void:
	coins_label.text = "Coins: " + str(amount)


func _update_level_label(level: int) -> void:
	level_label.text = "Level: " + str(level)


func _toggle_inventory_screen() -> void:
	inventory_ui.visible = !inventory_ui.visible
