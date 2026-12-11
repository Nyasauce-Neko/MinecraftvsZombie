class_name StatusEffect
extends Resource
@export var id:StringName
@export var duration:float
func activate() -> ActiveEffect:
	var a:ActiveEffect
	if GlobalConst.effects.has(id):
		a=load(GlobalConst.effects[id]).instantiate()
		a.duration=NumContained.init_base(duration)
		a.init()
	return a
static func init(sid:StringName,sduration:float) -> StatusEffect:
	var a:StatusEffect=StatusEffect.new()
	a.id=sid
	a.duration=sduration
	return a
