class_name NumModified
extends NumTwin
@export var modifiers:Array[Modifier]=[]
func modify() -> float:
	var r:float=base
	for i in modifiers:
		if is_instance_valid(i):
			r=i.operation(r)
	now=r
	return now
static func init(abase:float=0.0,amodifiers:Array[Modifier]=[]) -> NumModified:
	var a=new()
	a.base=abase
	a.modifiers=amodifiers
	a.modify()
	return a
func add_modifier(m:Modifier) -> float:
	modifiers.append(m)
	return modify()
func remove_modifier(m:Modifier) -> float:
	modifiers.erase(m)
	return modify()
