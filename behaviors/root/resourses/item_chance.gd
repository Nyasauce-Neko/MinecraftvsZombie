class_name ItemChance
extends Resource
@export var item:String
@export var chance:int
static func init(i:String,c:int) -> ItemChance:
	var r:ItemChance=ItemChance.new()
	r.item=i
	r.chance=c
	return r
