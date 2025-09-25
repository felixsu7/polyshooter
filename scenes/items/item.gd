class_name Item
extends Resource

enum Type {
	WEAPON,
	EQUIPMENT,
	CONSUMABLE,
}

@export var type: Type
@export var name: StringName
@export_multiline var description: String
@export var texture: Texture2D
