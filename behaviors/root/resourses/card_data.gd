class_name CardData
extends Resource
@export var type:GlobalConst.Type
@export var rarity:GlobalConst.CardRarity:
	set(v):
		rarity=v
		rarity_changed.emit(v)
		property_changed.emit()
@export var terrain_limit:GlobalConst.TerrainLimit
@export var terrain_override_admit:bool=true
@export var base_id:Dictionary[StringName,bool]
@export var team:GlobalConst.Team=GlobalConst.Team.FRIEND
@export var cost:int:
	set(v):
		cost=v
		cost_changed.emit(v)
		property_changed.emit()
@export var cd_time:float:
	set(v):
		cd_time=v
		cd_time_changed.emit(v)
		property_changed.emit()
@export var cd_from0:bool
@export var plant_type:GlobalConst.PlantType=GlobalConst.PlantType.NONE
signal cost_changed(new:int)
signal cd_time_changed(new:float)
signal rarity_changed(new:GlobalConst.CardRarity)
signal property_changed()
