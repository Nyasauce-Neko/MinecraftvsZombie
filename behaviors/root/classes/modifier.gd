class_name Modifier
extends Resource
@export var assistant:float=0.0
static func init(aassistant:float) -> Modifier:
	var a:Modifier=Modifier.new()
	a.assistant=aassistant
	return a
func operation(i:float) -> float:
	return i
