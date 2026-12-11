class_name NumContained
extends NumTwin
signal max_changed(v:bool)
signal min_changed(v:bool)
signal on_celling()
signal on_floor()
@export var vmax:float:
	set(v):
		if v<vmin:
			vmax=vmin
		else:
			vmax=v
		max_changed.emit(vmax)
		updated.emit()
@export var vmin:float:
	set(v):
		if v>vmax:
			vmin=vmax
		else:
			vmin=v
		min_changed.emit(vmin)
		updated.emit()
static func init(abase:float=0.0,amax:float=0.0,amin:float=0.0) -> NumContained:
	var a:NumContained=NumContained.new()
	a.base=abase
	a.vmax=amax
	a.vmin=amin
	a.reset(1.0)
	return a
static func init_base(abase:float) -> NumContained:
	return NumContained.init(abase,abase,0)
static func complete_set(anow:float,abase:float,amax:float,amin:float) -> NumContained:
	var a:NumContained=NumContained.init(abase,amax,amin)
	a.now=anow
	return a
static func init_from0(abase:float) -> NumContained:
	var a:NumContained=NumContained.init_base(abase)
	a.now=0
	return a
func change_base(abase:float) -> void:
	base=abase
	if abase<vmin:
		vmin=abase
	if abase>vmax:
		vmax=abase
func restrict() -> void:
	if now>=vmax:
		now=vmax
		on_celling.emit()
	elif now<=vmin:
		now=vmin
		on_floor.emit()
func set_value(v:float) -> void:
	now=v
	restrict()
func add(v:float) -> void:
	now+=v
	restrict()
func is_too_high() -> bool:
	return now>vmax
func is_too_low() -> bool:
	return now<vmin
func is_in_cradle(allow_celling:bool=true,allow_floor:bool=true) -> bool:
	return (now<vmax and now>vmin) or (allow_celling and is_on_celling()) or (allow_floor and is_on_floor())
func is_on_celling() -> bool:
	return now==vmax
func is_on_floor() -> bool:
	return now==vmin
func get_percentage() -> float:
	return (now-vmin)/(vmax-vmin)
func get_base_percentage() -> float:
	return (base-vmin)/(vmax-vmin)
func set_range(r:Range,reverse:bool=false) -> void:
	if is_instance_valid(r):
		r.max_value=vmax
		r.min_value=vmin
		if reverse:
			r.value=vmin+vmax-now
		else:
			r.value=now
