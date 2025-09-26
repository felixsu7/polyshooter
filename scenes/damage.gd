extends Node

enum Type {
	PHYSICAL,
}


class Info:
	var type: Type
	var amount: int
	var dealer: LivingCharacter
	var through: Node  # usually bullets
	var target: LivingCharacter
