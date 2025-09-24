class_name GameUI
extends CanvasLayer

@onready var player_healthbar: ProgressBar = $PlayerHealthbar
@onready var lost_screen: AspectRatioContainer = $LostScreen
@onready var coins_label: Label = $CoinsLabel
@onready var experience_bar: ProgressBar = $ExperienceBar
@onready var level_label: Label = $ExperienceBar/LevelLabel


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
