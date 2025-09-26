class_name TextPopup
extends Node2D

const SelfScene = preload("./text_popup.tscn")


static func summon(where: Vector2, text: String, color: Color) -> TextPopup:
	var popup := SelfScene.instantiate() as TextPopup
	popup.get_node("Label").text = text
	popup.get_node("Label").self_modulate = color
	popup.global_position = where

	return popup
