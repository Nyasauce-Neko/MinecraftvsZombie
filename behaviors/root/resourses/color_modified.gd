class_name ColorModified
extends Resource
@export var base:Color=Color(1.0,1.0,1.0,1.0)
@export var modifiers:Array[ColorModifier]=[]
@export var now:Color:
	set(v):
		color_changed.emit(v)
		now=v
signal color_changed(new:Color)
static func init(b:Color,m:Array[ColorModifier]) -> ColorModified:
	var r:ColorModified=new()
	r.base=b
	r.modifiers=m
	r.result()
	return r
func result() -> Color:
	var r:Color=base
	for i in modifiers:
		if is_instance_valid(i):
			r=i.operation(r)
	now=r
	return now
func add(m:ColorModifier) -> Color:
	modifiers.append(m)
	return result()
func remove(m:ColorModifier) -> Color:
	modifiers.erase(m)
	return result()
