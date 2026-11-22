class_name ActiveEffect
extends Sprite2D
@export var id:String
@export var duration:NumContained
@export var target:Combatant
@export var time_amplifier:NumModified=NumModified.init(1.0,[])
@export var inited:bool=false
@export var active:bool=false
func apply() -> void:
	pass
func clear() -> void:
	pass
func _ready() -> void:
	if not active:
		apply()
		active=true
func _exit_tree() -> void:
	if active:
		clear()
		active=false
func _process(delta: float) -> void:
	if duration.is_on_floor():
		queue_free()
	elif duration.is_in_cradle():
		duration.add(-delta*time_amplifier.now)
