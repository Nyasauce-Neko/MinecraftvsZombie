class_name TargetArray
extends Resource
var targets:Array[Combatant]=[]
static func init(a:Array[Combatant]) -> TargetArray:
	var r:TargetArray=TargetArray.new()
	r.targets=a
	return r
