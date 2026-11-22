class_name MapRow
extends Resource
@export var terrain:Array[GlobalConst.Terrain]
@export var limit:GlobalConst.TerrainLimit
@export var cost_modifier:Modifier
static func row(t:Array[GlobalConst.Terrain],c:Modifier,l:GlobalConst.TerrainLimit) -> MapRow:
	var r:MapRow=MapRow.new()
	r.terrain=t
	r.cost_modifier=c
	r.limit=l
	return r
