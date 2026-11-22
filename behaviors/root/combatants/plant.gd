class_name Plant
extends Combatant
@export var plant_type:GlobalConst.PlantType
@export var grid_pos:Vector2i:
	set(v):
		position=GlobalFunc.grid_to_world(v)
		grid_pos=v
@export var sleeping:bool=false
@export var is_mushroom:bool=false
@export var terrain_override:GlobalConst.Terrain=GlobalConst.Terrain.ALLOW
func init() -> void:
	team=GlobalConst.Team.FRIEND
	health=NumContained.init_base(300)
	init_direction=Vector2i.RIGHT
	hypnotized_direction=Vector2i.LEFT
	super.init()
func detect() -> bool:
	return not sleeping
func _ready() -> void:
	super._ready()
	if is_mushroom and is_instance_valid(level) and is_instance_valid(level.map_scene) and level.map_scene.weather in MapScene.MUSHROOM_SLEEP:
		sleeping=true
