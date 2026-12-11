class_name AddModifier
extends Modifier
static func init(aassistant:float) -> AddModifier:
	var a:AddModifier=AddModifier.new()
	a.assistant=aassistant
	return a
func operation(i:float) -> float:
	return i+assistant
