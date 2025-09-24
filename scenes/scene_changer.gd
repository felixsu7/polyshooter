extends Node

enum Scenes {
	MAIN_MENU,
	MAP,
}


func change_scene(scene: Scenes) -> void:
	var selected_scene: PackedScene
	match scene:
		Scenes.MAIN_MENU:
			get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")
		Scenes.MAP:
			get_tree().change_scene_to_file("res://scenes/map/map.tscn")
