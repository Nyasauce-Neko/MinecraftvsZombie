class_name IceBomb
extends SnowPea
func init() -> void:
	super.init()
	self.id=&"mvz:ice_bomb"
	self.damage=0
	self.effects=[StatusEffect.init(&"mvz:freeze",5.0)]
func _ready() -> void:
	$Area2D.collision_layer=Height.PHANTOM
	$Area2D.collision_mask=Height.ALL
func other_effects(body:Combatant) -> void:
	explode()
	super.other_effects(body)
func explode() -> void:
	for i in $Area2D.get_overlapping_bodies():
		if i is Combatant:
			if GlobalFunc.is_enemy(i,team):
				i.apply_effects(effects)
func other_effects_shield(body:Shield) -> void:
	explode()
	super.other_effects_shield(body)
