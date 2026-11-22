class_name Repeater
extends SimpleShooter
func init() -> void:
	super.init()
	self.id=&"mvz:repeater"
	self.bullet_type=&"mvz:pea"
	self.cd=NumContained.init_base(1.2)
	self.cd_after=NumContained.init_from0(0.2)
	self.plant_type=GlobalConst.PlantType.OCCUPY
	cd_after.on_floor.connect(super_skill)
func ready() -> void:
	$RayCast2D.collision_mask=Height.MEDIUM
	super.ready()
func skill() -> void:
	super_skill()
	if has_node("Sprite2D"):
		$Sprite2D.play()
func super_skill() -> void:
	super.skill()
func detect() -> bool:
	return super.detect() and ray_detecting($RayCast2D,false)
