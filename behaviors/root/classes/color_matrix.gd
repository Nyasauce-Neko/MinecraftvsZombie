class_name ColorMatrix
extends ColorModifier
var r:Color
var g:Color
var b:Color
var a:Color
func operation(c:Color) -> Color:
	var o:Color
	o.r=c.r*r.r+c.g*g.r+c.b+b.r+c.a*a.r
	o.g=c.r*r.g+c.g*g.g+c.b*b.g+c.a*a.g
	o.b=c.r*r.b+c.g*g.b+c.b*b.b+c.a*a.b
	o.a=c.r*r.a+c.g*g.a+c.b*b.a+c.a*a.a
	return o
static func martix(red:Color,green:Color,blue:Color,alpha:Color) -> ColorMatrix:
	var o:ColorMatrix=new()
	o.r=red
	o.g=green
	o.b=blue
	o.a=alpha
	return o
