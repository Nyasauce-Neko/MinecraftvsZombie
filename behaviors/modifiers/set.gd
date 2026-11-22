class_name SetModifier
extends Modifier
static func init(aassistant:float) -> SetModifier:
	var a:SetModifier=SetModifier.new()
	a.assistant=aassistant
	return a
func operation(i:float) -> float:
	return assistant
