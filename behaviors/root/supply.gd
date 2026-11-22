class_name Supply
extends Area2D
signal collect(value:int)
@export var level:Level:
	set(v):
		level=v
		if is_instance_valid(v):
			_on_level_set()
@export var auto_pickup:bool=false
@export var life:NumContained=NumContained.init_base(0.2)
@export var animation_original_pos:Vector2
@export var animation_jump_height:float
@export var collected:bool=false
@export var value:int
@export var inited:bool=false
func _on_level_set() -> void:
	pass
func _init() -> void:
	if not inited:
		init()
		inited=true
func init() -> void:
	pass
func _ready() -> void:
	if auto_pickup:
		pickup()
@warning_ignore("unused_parameter")
func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if collected:
		return
	if event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT and event.is_pressed():
		pickup()
func pickup() -> void:
	life.reset(1.0)
	collected=true
	animation_original_pos=position
	collect.emit(value)
func _process(delta: float) -> void:
	if not life.is_on_floor():
		life.add(-delta*life.base)
		var t:float=life.get_percentage()
		if collected:
			position=animation_original_pos+(1-t)*Vector2(0.0,-128.0)
			modulate.a=t
		else:
			position=animation_original_pos+4*(1-t)*t*Vector2(0.0,-animation_jump_height)
	else:
		if collected:
			queue_free()
