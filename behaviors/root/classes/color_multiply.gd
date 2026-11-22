class_name ColorMultiply
extends ColorModifier
var modulate:Color=Color(0.0,0.0,0.0,1.0)
func operation(c:Color) -> Color:
	return c*modulate
static func init(m:Color) -> ColorMultiply:
	var r:ColorMultiply=new()
	r.modulate=m
	return r
