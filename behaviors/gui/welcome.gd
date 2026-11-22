class_name Welcome
extends Control
@export var label:Label
@export var label_state:NumContained=NumContained.init_from0(1.0)
@export var blink_showing:bool=true
func _ready() -> void:
	if has_node(^"TextureRect/Label"):
		label=$TextureRect/Label
	label_state.now_changed.connect(label_state_update)
	label_state.on_celling.connect(blink_change)
	label_state.on_floor.connect(blink_change)
	$Button.pressed.connect(start)
	$TextureRect/Label.text=GlobalFunc.translate(&"gui.welcome.start")
func _process(delta: float) -> void:
	label_state.add(Combatant.flip_int(not blink_showing)*delta)
@warning_ignore("unused_parameter")
func label_state_update(v:float) -> void:
	if is_instance_valid(label):
		label.self_modulate.a=label_state.get_percentage()
func blink_change() -> void:
	blink_showing=not blink_showing
func start() -> void:
	if GlobalConst.guis.has(&"main"):
		get_tree().change_scene_to_packed(load(GlobalConst.guis["main"]))
