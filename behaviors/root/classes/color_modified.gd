class_name ColorModified
extends Resource
@export var base:Color
@export var modifiers:Array[ColorModifier]=[]
static func init(b:Color,m:Array[ColorModifier]) -> ColorModified:
	var r:ColorModified=new()
	r.base=b
	r.modifier=m
	return r
func result() -> Color:
	var r:Color=base
	for i in modifiers:
		r=i.operation(r)
	return r
