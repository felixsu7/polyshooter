extends Node


static func lerped_look_at(pos: Vector2, rotation: float, to: Vector2, weight: float) -> float:
	var target_rotation := pos.direction_to(to).angle()
	return lerp_angle(rotation, target_rotation, weight)
