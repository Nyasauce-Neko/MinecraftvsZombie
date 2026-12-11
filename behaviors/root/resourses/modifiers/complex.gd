class_name ComplexModifier
extends Modifier
var modifiers:Array[Modifier]
func operation(i:float) -> float:
	for j in modifiers:
		i=j.operation(i)
	return i
static func init_compound(modifier_s:Array[Modifier]):
	var r:ComplexModifier=ComplexModifier.new()
	r.modifiers=modifier_s
	return r
