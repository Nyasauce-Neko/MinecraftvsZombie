class_name Peashooter
extends SimpleShooter
func init() -> void:
	super.init()
	self.id=&"mvz:peashooter"
	self.bullet_type=&"mvz:pea"
	self.cd=NumContained.init_base(1.4)
	self.plant_type=GlobalConst.PlantType.OCCUPY
func ready() -> void:
	$RayCast2D.collision_mask=Height.MEDIUM
	super.ready()
func detect() -> bool:
	return super.detect() and ray_detecting($RayCast2D,false)
func skill() -> void:
	super.skill()
	if has_node(^"Sprite2D") and not $Sprite2D.is_playing():
		$Sprite2D.play()
