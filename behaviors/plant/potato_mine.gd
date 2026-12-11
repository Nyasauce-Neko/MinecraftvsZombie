class_name PotatoMine
extends Attacker
@export var out_of_earth:bool=false
func init() -> void:
	super.init()
	self.id=&"mvz:potato_mine"
	self.cd=NumContained.init_base(15)
	self.plant_type=GlobalConst.PlantType.OCCUPY
	self.collision_layer=Height.MINE
func ready() -> void:
	$Fuse.collision_mask=Height.MINE
	$Area2D.collision_mask=Height.MINE
	super.ready()
func skill() -> void:
	$Sprite2D.frame=1
	$CollisionShape2D.disabled=true
	$Fuse.monitoring=true
	out_of_earth=true
	cd.now=-1
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	$Fuse.position+=Vector2(0,0)
	$Area2D.position+=Vector2(0,0)
func explode():
	area_detecting($Area2D,true)
	for i in area_targets[$Area2D as Area2D].targets:
		i.take_damage_body(1800,DamageType.EXPLOSION)
	if has_node(^"GPUParticles2D"):
		var p:GPUParticles2D=$GPUParticles2D
		p.reparent(level.battle_node,true)
		p.finished.connect(p.queue_free)
		p.emitting=true
	die(false)
func _on_fuse_body_entered(body: Node2D) -> void:
	if body is Combatant and GlobalFunc.is_enemy(body,team):
		explode()
func death_whisper_spectacular() -> void:
	explode()
