class_name Grassland
extends MapScene
func _init() -> void:
	var v:GlobalConst.Terrain=GlobalConst.Terrain.GRASS
	var a:Array[MapRow]=[]
	a.resize(5)
	for i in range(5):
		a[i]=MapRow.row([v,v,v,v,v,v,v,v,v],Modifier.init(0.0),GlobalConst.TerrainLimit.GRASS)
	terrain=a
