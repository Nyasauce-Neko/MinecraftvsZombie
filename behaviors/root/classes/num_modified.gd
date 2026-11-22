class_name NumModified
extends NumTwin
@export var modifiers:Array[Modifier]=[]
func modify() -> void:
	var a:float=base
	modifiers=modifiers.filter(func(b:Modifier):return b!=null)
	if modifiers.size()!=0:
		for i in modifiers:
			a=i.operation(a)
	now=a
static func init(abase:float=0.0,amodifiers:Array[Modifier]=[]) -> NumModified:
	var a=new()
	a.preset(abase)
	a.modifiers=amodifiers
	return a
func add_modifier(m:Modifier):
	modifiers.append(m)
	modify()
func remove_modifier(m:Modifier):
	modifiers.erase(m)
	modify()
