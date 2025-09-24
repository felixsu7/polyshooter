@tool
extends EditorScript


func _run() -> void:
	for i in range(100):
		print(
			(
				str(i)
				+ "   "
				+ str(xp_equation(i))
				+ " / "
				+ str(
					xp_to_level(xp_equation(i)),
					" / " + str(xp_equation(xp_to_level(i))),
					" / ",
					xp_equation(xp_to_level(i)) - i
				)
			)
		)


func xp_equation(x: int) -> int:
	return ceili(0.45 * x ** 3 + 3.4 * x ** 2 - 3.85)


func xp_to_level(xp: int) -> int:
	var level: int
	while xp_equation(level) < xp:
		level += 1
	return level
