extends Level
func init() -> void:
	self.level_name=&"test_world"
	self.slot_type=SlotType.NORMAL
	self.scene_preset=&"mvz:grassland_day"
	self.generator_type=&"mvz:wave"
func generator_set() -> void:
	super.generator_set()
	if generator is WaveGenerator:
		generator.flag.x=2
		var p:Array[StringName]=[&"mvz:ordinary",&"mvz:conehead"]
		generator.enemy_pool=p
