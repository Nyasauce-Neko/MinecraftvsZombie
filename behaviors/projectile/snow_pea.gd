class_name SnowPea
extends Pea
func init() -> void:
	super.init()
	self.id=&"mvz:snow_pea"
	self.effects=[StatusEffect.init(&"mvz:slowness",10.0)]
func _ready() -> void:
	$Particles2D.emitting=true
func particle_process() -> void:
	var s:GPUParticles2D
	if has_node(^"GPUParticles2D"):
		s=$GPUParticles2D
		s.reparent(level.battle_node)
		s.finished.connect(s.queue_free)
		s.emitting=true
@warning_ignore("unused_parameter")
func other_effects(body:Combatant) -> void:
	particle_process()
@warning_ignore("unused_parameter")
func other_effects_shield(body:Shield) -> void:
	particle_process()
