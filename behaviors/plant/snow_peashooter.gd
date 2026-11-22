class_name SnowPeashooter
extends SimpleShooter
@export var bag:ShuffleBag=ShuffleBag.init([ItemChance.init("mvz:snow_pea",98),ItemChance.init("mvz:ice_bomb",2)])
func init() -> void:
	super.init()
	self.id=&"mvz:snow_peashooter"
	self.bullet_type=&"mvz:snow_pea"
	self.cd=NumContained.init_base(1.4)
	self.plant_type=GlobalConst.PlantType.OCCUPY
func ready() -> void:
	$RayCast2D.collision_mask=Height.MEDIUM
	super.ready()
func detect() -> bool:
	return super.detect() and ray_detecting($RayCast2D,false)
func skill() -> void:
	bullet_type=bag.draw_the_lots()
	super.skill()
	if has_node("Sprite2D"):
		$Sprite2D.play()
