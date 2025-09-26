extends Node

signal damage_dealt(info: Damage.Info)
signal damage_taken(amount: int, orignal: Damage.Info)
signal character_died(who: LivingCharacter, from: Damage.Info)

signal bullet_shot(by: LivingCharacter, where: Vector2, rotation: float, type: BulletType)

signal item_obtained(what: Item, through: Node)
signal item_equipped(what: Item)
signal item_used(what: Item)

signal item_display_pressed(what: ItemDisplay, item: Item)

signal score_changed(old: int, new: int)
signal coins_changed(old: int, new: int)
signal experience_changed(old: int, new: int)
signal level_changed(old: int, new: int)

signal ai_directive_given(player_pos: Vector2)
