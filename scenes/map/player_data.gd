extends Node

signal score_changed(old: int, new: int)
signal coins_changed(old: int, new: int)
signal experience_changed(old: int, new: int)
signal level_changed(old: int, new: int)

@export var inventory: Inventory

var score: int
var highest_score: int
var coins: int
var experience: int
var level: int = 1

@onready var game_ui: GameUI = $"../GameUI"
@onready var camera: Camera2D = $"../Camera2D"
@onready var player: Player = $"../Player"


func _ready() -> void:
	Damage.character_died.connect(_on_character_died)
	Damage.damage_taken.connect(_on_damage_taken)


func _on_damage_taken(amount: int, original: Damage.Info) -> void:
	if original.target is Player and original.target.health <= 0:
		camera.shake(50, 0.5)


func _on_character_died(who: LivingCharacter, from: Damage.Info):
	if who.is_in_group("ememy"):
		ememy_died(who, from)
	if who is Player:
		game_ui.toggle_lost_screen(true)


func ememy_died(who: LivingCharacter, from: Damage.Info) -> void:
	var calculated_score := who.max_health
	# TODO FIXME
	gain_score(calculated_score)
	gain_coins(calculated_score / 2)
	gain_experience(calculated_score)


func gain_score(amount: int) -> void:
	var old_score = score
	score += amount
	score_changed.emit(old_score, score)


func gain_coins(amount: int) -> void:
	var old_coins = coins
	coins += amount
	coins_changed.emit(old_coins, coins)


func gain_experience(amount: int) -> void:
	var old_experience = experience
	experience += amount
	experience_changed.emit(old_experience, experience)

	var old_level = level
	level = xp_to_level(experience)
	if level != old_level:
		level_changed.emit(old_level, level)


func xp_equation(x: int) -> int:
	return ceili(0.45 * x ** 3 + 3.4 * x ** 2 - 3.85)


func xp_to_level(xp: int) -> int:
	var level: int
	while xp_equation(level) < xp:
		level += 1
	return level


func _on_coins_changed(old: int, new: int) -> void:
	game_ui.update_coins(new)


func _on_experience_changed(old: int, new: int) -> void:
	game_ui.update_player_expbar(
		xp_equation(xp_to_level(new)) - xp_equation(xp_to_level(new) - 1),
		new - xp_equation(xp_to_level(new) - 1)
	)
	print(game_ui.experience_bar.value, " ", game_ui.experience_bar.max_value, " ", new)


func _on_level_changed(old: int, new: int) -> void:
	game_ui.update_level_label(new)


func _on_pickups_item_picked_up(item: Item) -> void:
	inventory.items.append(item)
	game_ui.update_inventory(inventory, 0)
