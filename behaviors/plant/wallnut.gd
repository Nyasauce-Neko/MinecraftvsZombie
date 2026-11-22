class_name Wallnut
extends Wall
func init() -> void:
	super.init()
	self.id=&"mvz:wallnut"
	self.cd=NumContained.init_base(1)
	self.plant_type=GlobalConst.PlantType.OCCUPY
func detect() -> bool:
	cd.now=-1
	return false
