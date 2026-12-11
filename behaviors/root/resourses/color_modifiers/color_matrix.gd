class_name ColorMatrix
extends ColorModifier
@export var r:Color=Color(1.0,0.0,0.0,0.0)
@export var g:Color=Color(0.0,1.0,0.0,0.0)
@export var b:Color=Color(0.0,0.0,1.0,0.0)
@export var a:Color=Color(0.0,0.0,0.0,1.0)
func operation(c:Color) -> Color:
	var o:Color
	o.r=c.r*r.r+c.g*g.r+c.b+b.r+c.a*a.r
	o.g=c.r*r.g+c.g*g.g+c.b*b.g+c.a*a.g
	o.b=c.r*r.b+c.g*g.b+c.b*b.b+c.a*a.b
	o.a=c.r*r.a+c.g*g.a+c.b*b.a+c.a*a.a
	return o
static func matrix(red:Color,green:Color,blue:Color,alpha:Color) -> ColorMatrix:
	var o:ColorMatrix=new()
	o.r=red
	o.g=green
	o.b=blue
	o.a=alpha
	return o
static func diag(color:Color) -> ColorMatrix:
	return matrix(
		Color(color.r,0.0,0.0,0.0),
		Color(0.0,color.g,0.0,0.0),
		Color(0.0,0.0,color.b,0.0),
		Color(0.0,0.0,0.0,color.a)
	)
