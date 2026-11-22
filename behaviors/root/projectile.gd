class_name Projectile
extends Area2D
@export var level:Level=null
@export var team:GlobalConst.Team
@export var id:StringName
@export var damage:int
@export var damage_type:StringName=DamageType.PROJECTILE
@export var motion:Vector2:
	set(value):
		motion=value
		if is_inside_tree() and has_node(^"Sprite2D"):
			$Sprite2D.rotation=motion.angle()
@export var piercing:bool
@export var tracing_value:float=0.0
@export var effects:Array[StatusEffect]
@export var hit:Array[Combatant]
@export var target:Combatant=null
@export var angular_velocity:float
@export var inited:bool=false
func _init() -> void:
	if not inited:
		init()
		inited=true
func init() -> void:
	collision_layer=Height.PHANTOM
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	area_entered.connect(_on_area_entered)
func _physics_process(delta: float) -> void:
	var acc:Vector2=Vector2(0.0,0.0)
	if is_instance_valid(target):
		acc=target.position-position
	elif not is_zero_approx(tracing_value):
		trace_detect()
	motion+=acc*tracing_value*delta
	position+=motion*delta
	direction_align(delta)
func direction_align(delta:float) -> void:
	if has_node(^"Sprite2D") and ($Sprite2D is Sprite2D or $Sprite2D is AnimatedSprite2D):
		if is_zero_approx(angular_velocity):
			$Sprite2D.rotation=motion.angle()
		else:
			$Sprite2D.rotate(angular_velocity*delta)
func trace_detect() -> void:
	var a:Array[Combatant]=[]
	var c:Array=level.battle_node.get_children()
	for i in c:
		if i is Combatant:
			if (not i in hit) and GlobalFunc.is_enemy(i,team) and i.collision_layer&collision_mask:
				a.append(i)
	if a.size()!=0:
		var d1:float=INF
		var d2:float
		var t:Combatant
		for i in a:
			d2=i.position.distance_squared_to(position)
			if d2<d1:
				d1=d2
				t=i
		target=t
		target.forgive_me.connect(on_target_beg_for_mercy)
func on_target_beg_for_mercy() -> void:
	if is_instance_valid(target):
		target.forgive_me.disconnect(on_target_beg_for_mercy)
	target=null
func _on_body_entered(body:Node2D) -> void:
	if body is Combatant:
		if target==body:
			target=null
		if GlobalFunc.is_enemy(body,team) and (not (body in hit)):
			body.apply_effects(effects)
			body.take_damage(damage,damage_type)
			other_effects(body)
			hit.append(body)
			if not piercing:
				queue_free()
	elif body is Shield:
		if GlobalFunc.is_enemy(body.owner_combatant,team):
			body.take_damage(damage,damage_type)
			other_effects_shield(body)
			if not piercing:
				queue_free()
func _on_body_exited(body:Node2D) -> void:
	if body is Combatant:
		hit.erase(body)
@warning_ignore("unused_parameter")
func other_effects(body:Combatant) -> void:
	pass
@warning_ignore("unused_parameter")
func other_effects_shield(body:Shield) -> void:
	pass
func _on_area_entered(area:Area2D) -> void:
	if area is Boundary:
		queue_free()
