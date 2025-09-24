extends Node

signal damage_dealt(DamageInfo)
signal damage_taken(amount: int, orignal: Info)
signal character_died(who: LivingCharacter, from: Info)

enum Type {
	PHYSICAL,
}


class Info:
	var type: Type
	var amount: int
	var dealer: LivingCharacter
	var through: Node  # usually bullets
	var target: LivingCharacter
