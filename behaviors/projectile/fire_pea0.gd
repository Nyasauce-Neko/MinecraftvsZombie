class_name FirePea0
extends Pea
var fire_damage:int=20
func combatant_effects(body:Combatant) -> bool:
	var b:bool=super.combatant_effects(body)
	for i in $Area2D.get_overlapping_bodies():
		if i is Combatant:
			if GlobalFunc.is_enemy(i,team) and (((self.collision_mask<<1)|self.collision_mask|(self.collision_mask>>1))&i.collision_layer)!=0:
				i.take_damage(fire_damage,DamageType.FIRE)
	return b
func init() -> void:
	super.init()
	self.id=&"mvz:fire_pea"
	self.damage=20
func _ready() -> void:
	$Sprite2D/AnimatedSprite2D.play()
	$Area2D.collision_mask=Height.ALL
func shield_effects(body:Shield) -> bool:
	var b:bool=super.shield_effects(body)
	body.take_damage(fire_damage,DamageType.FIRE)
	return b
static func from_pea(f:Pea) -> FirePea0:
	var r:FirePea0
	if GlobalConst.bullet_scenes.has(&"mvz:fire_pea"):
		r=load(GlobalConst.bullet_scenes[&"mvz:fire_pea0"]).instantiate() as FirePea0
		r.level=f.level
		r.motion=f.motion
		r.collision_mask=f.collision_mask
		r.piercing=f.piercing
		r.tracing_value=f.tracing_value
		r.hit=f.hit
		r.left_torchwood=false
	else:
		r=null
	return r
