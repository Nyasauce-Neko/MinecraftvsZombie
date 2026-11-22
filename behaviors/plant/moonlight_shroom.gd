class_name MoonlightShroom
extends Plant
@export var grown_up_count:int=60
func init() -> void:
	super.init()
	self.id=&"mvz:moonlight_shroom"
	self.cd=NumContained.init_base(1)
	self.cd_after=NumContained.init_base(1)
	self.plant_type=GlobalConst.PlantType.OCCUPY
	cd_after.on_floor.connect(_on_cd_after_on_floor)
func produce() -> void:
	level.sunlight+=1
func skill() -> void:
	produce()
	if grown_up_count>0:
		grown_up_count-=1
		if grown_up_count==0:
			$Sprite2D.frame=1
func _on_cd_after_on_floor() -> void:
	if grown_up_count<=0:
		produce()
