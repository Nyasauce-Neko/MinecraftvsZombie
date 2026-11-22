class_name Shield
extends StaticBody2D
const crack_value:Array[float]=[1.0,0.75,0.5,0.25,0.0]
@export var id:StringName
@export var health:NumContained
@export var invulnerable:bool=false
@export var immune:Array[StringName]=[]
@export var sensitive:Array[StringName]=[]
@export var owner_combatant:Combatant
@export var inited:bool=false
func _init() -> void:
	if not inited:
		init()
		inited=true
func init() -> void:
	health.on_floor.connect(queue_free)
func take_damage(damage:float,type:StringName):
	if not (invulnerable or type in immune):
		if type in sensitive:
			queue_free()
		elif health.is_in_cradle():
			health.add(-damage)
			if has_node(^"AnimatedSprite2D"):
				damage_visual_reaction($AnimatedSprite2D)
	var a=health.get_percentage()
	for i in range(crack_value.size()-1):
		if has_node(^"AnimatedSprite2D") and a<=crack_value[i] and a>crack_value[i+1]:
			$AnimatedSprite2D.frame=i
			break
func damage_visual_reaction(s:AnimatedSprite2D):
	s.self_modulate=Color(1.0,0.0,0.0)
	await get_tree().create_timer(0.1).timeout
	s.self_modulate=Color(1.0,1.0,1.0)
