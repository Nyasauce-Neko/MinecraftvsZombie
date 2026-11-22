class_name NumTwin
extends Resource
@export var base:float:
	set(v):
		base=v
		base_changed.emit(v)
		updated.emit()
@export var now:float:
	set(v):
		now=v
		now_changed.emit(v)
		updated.emit()
		if v==base:
			back.emit()
signal back()
signal base_changed(v:float)
signal now_changed(v:float)
signal updated()
func reset(amplifier:float=1.0) -> void:
	now=base*amplifier
func preset(abase:float) -> void:
	base=abase
	now=abase
static func init(abase:float=0.0) -> NumTwin:
	var a=new()
	a.preset(abase)
	return a
func get_percentage() -> float:
	return now/base
