class_name Sunflower
extends Producer
func init() -> void:
	super.init()
	self.id=&"mvz:sunflower"
	self.cd=NumContained.init_base(24)
	self.plant_type=GlobalConst.PlantType.OCCUPY
	self.cd.set_value(5)
func skill() -> void:
	produce(&"mvz:sunlight",Vector2(0,0))
