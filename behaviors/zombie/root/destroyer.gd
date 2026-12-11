class_name Destroyer
extends Zombie
@export var target:Combatant
@export var damage:int
@export var hand:Area2D
@export var hand_mask:int:
	set(v):
		if is_instance_valid(hand):
			hand.collision_mask=v
		hand_mask=v
func _on_body_entered(body:Node2D) -> void:
	var b:bool=is_instance_valid(target)
	if (body is Combatant) and GlobalFunc.is_enemy(body,team):
		if is_instance_valid(body):
			target=body
			if not b:
				speed.add_modifier(eating_modifier)
				animation_change(true)
			cd.reset()
func _on_body_exited(body:Node2D) -> void:
	if body==target:
		_on_no_targets()
func skill() -> void:
	target.take_damage(damage,DamageType.MOB_ATTACK)
func detect() -> bool:
	var r:bool=is_instance_valid(target)
	if not r:
		_on_no_targets()
	return r
func _on_no_targets() -> void:
	var a:Array[Combatant]=[]
	for i in hand.get_overlapping_bodies():
		if i is Combatant:
			if is_instance_valid(i) and GlobalFunc.is_enemy(i,team):
				a.append(i)
	if a.size()==0:
		target=null
		speed.remove_modifier(eating_modifier)
		animation_change(false)
	else:
		var b:bool=false
		var s:Plant=null
		for i in a:
			b=false
			if i is Plant:
				if i.plant_type==GlobalConst.PlantType.PROTECT:
					target=i
					return
				elif i.plant_type==GlobalConst.PlantType.SUPPORT:
					s=i
					b=true
			if not b:
				target=i
				return
		target=s
@warning_ignore("unused_parameter")
func animation_change(b:bool) -> void:
	pass
func _ready() -> void:
	hand_bind()
	hand.body_entered.connect(_on_body_entered)
	hand.body_exited.connect(_on_body_exited)
	super._ready()
func hand_bind() -> void:
	if (not is_instance_valid(hand)) and has_node(^"Hand") and $Hand is Area2D:
		hand=$Hand
