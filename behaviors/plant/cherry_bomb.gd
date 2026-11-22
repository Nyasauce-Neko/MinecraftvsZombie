class_name CherryBomb
extends Bomb
func init() -> void:
	super.init()
	self.id=&"mvz:cherry_bomb"
	self.cd=NumContained.init_base(0.8)
	self.cd_before=NumContained.init_base(0.2)
	self.plant_type=GlobalConst.PlantType.OCCUPY
func ready() -> void:
	$Area2D.collision_mask=Height.ALL
	$Sprite2D.frame=0
	$Sprite2D.play()
	super.ready()
func detect() -> bool:
	area_detecting($Area2D,true)
	return super.detect()
func _process(delta: float) -> void:
	super._process(delta)
	var h:float=2.0-cd_before.get_percentage()
	$Sprite2D.scale=Vector2(0.25*h,0.25*h)
func skill() -> void:
	if has_node(^"GPUParticles2D"):
		var p:GPUParticles2D=$GPUParticles2D
		p.reparent(level.battle_node,true)
		p.finished.connect(p.queue_free)
		p.emitting=true
	set_off($Area2D)
	die(false)
