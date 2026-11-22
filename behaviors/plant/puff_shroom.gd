class_name PuffShroom
extends SimpleShooter
func init() -> void:
	super.init()
	self.id=&"mvz:puff_shroom"
	self.bullet_type=&"mvz:puff"
	self.plant_type=GlobalConst.PlantType.OCCUPY
	self.cd=NumContained.init_base(1.4)
	self.collision_layer=Height.SHORT
	self.bullet_height=Height.SHORT_BULLET
	self.bullet_offset=Vector2(32.0,16.0)
func _ready() -> void:
	super._ready()
	$RayCast2D.collision_mask=Height.SHORT_BULLET
func detect() -> bool:
	return ray_detecting($RayCast2D,false)
