class_name PlayerData
extends Node

var score: int
var highest_score: int
var coins: int
var experience: int
var level: int = 1

@onready var game_ui: GameUI = $"../GameUI"
@onready var camera: Camera2D = $"../Camera2D"
@onready var player: Player = $"../Player"


func _ready() -> void:
	SignalBus.character_died.connect(_on_character_died)
	SignalBus.damage_taken.connect(_on_damage_taken)
	SignalBus.item_obtained.connect(_on_item_obtained)
	SignalBus.item_display_pressed.connect(_on_item_display_pressed)


func _on_damage_taken(amount: int, original: Damage.Info) -> void:
	if original.target is Player and original.target.health <= 0:
		camera.shake(50, 0.5)


func _on_character_died(who: LivingCharacter, from: Damage.Info):
	if who.is_in_group("ememy"):
		_ememy_died(who, from)


func _on_item_obtained(what: Item, through: Node) -> void:
	player.inventory.items.append(what)
	game_ui.update_inventory(player.inventory, 0)


func _ememy_died(who: LivingCharacter, from: Damage.Info) -> void:
	var calculated_score := who.max_health
	# TODO FIXME
	gain_score(calculated_score)
	gain_coins(calculated_score / 2)
	gain_experience(calculated_score)


func gain_score(amount: int) -> void:
	var old_score = score
	score += amount
	SignalBus.score_changed.emit(old_score, score)


func gain_coins(amount: int) -> void:
	var old_coins = coins
	coins += amount
	SignalBus.coins_changed.emit(old_coins, coins)


func gain_experience(amount: int) -> void:
	var old_experience = experience
	experience += amount
	SignalBus.experience_changed.emit(old_experience, experience)

	var old_level = level
	level = xp_to_level(experience)
	if level != old_level:
		SignalBus.level_changed.emit(old_level, level)


func _on_item_display_pressed(what: ItemDisplay, item: Item) -> void:
	if item is ItemWeapon:
		player.inventory.wielding_weapon = item


static func xp_equation(x: int) -> int:
	return ceili(0.45 * x ** 3 + 3.4 * x ** 2 - 3.85)


static func xp_to_level(xp: int) -> int:
	var level: int
	while xp_equation(level) < xp:
		level += 1
	return level
