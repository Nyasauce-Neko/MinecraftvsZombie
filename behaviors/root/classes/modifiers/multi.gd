class_name MultiModifier
extends Modifier
static func init(aassistant:float) -> MultiModifier:
	var a:MultiModifier=MultiModifier.new()
	a.assistant=aassistant
	return a
func operation(i:float) -> float:
	return i*assistant
