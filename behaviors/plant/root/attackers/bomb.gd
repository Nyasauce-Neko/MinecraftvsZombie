class_name Bomb
extends Attacker
var damage:int=1800
var explosion_type:String=DamageType.EXPLOSION
var explosion_effect:Array[StatusEffect]=[]
func set_off(a:Area2D) -> void:
	var t:TargetArray=null
	var ut:TargetArray=null
	if area_targets.has(a):
		t=area_targets[a]
	if undetectable_area_targets.has(a):
		ut=undetectable_area_targets[a]
	if is_instance_valid(t) and is_instance_valid(ut):
		for i in (t.targets+ut.targets):
			i.take_damage_body(damage,explosion_type)
			i.apply_effects(explosion_effect)
func death_whisper_spectacular() -> void:
	if detect():
		skill()
func detect() -> bool:
	invulnerable=super.detect()
	return invulnerable
func ready() -> void:
	super.ready()
	detect()
