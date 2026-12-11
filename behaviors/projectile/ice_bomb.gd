class_name IceBomb
extends Projectile
func init() -> void:
	super.init()
	self.id=&"mvz:ice_bomb"
	self.damage=0
	self.effects=[StatusEffect.init(&"mvz:freeze",5.0)]
func _ready() -> void:
	$Area2D.collision_layer=Height.PHANTOM
	$Area2D.collision_mask=Height.ALL
func explode() -> void:
	for i in $Area2D.get_overlapping_bodies():
		if i is Combatant:
			if GlobalFunc.is_enemy(i,team):
				i.apply_effects(effects)
func particle_process() -> void:
	var s:GPUParticles2D
	if has_node(^"GPUParticles2D"):
		s=$GPUParticles2D
		s.reparent(level.battle_node)
		s.finished.connect(s.queue_free)
		s.emitting=true
func _exit_tree() -> void:
	explode()
	particle_process()
