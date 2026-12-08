class_name Combatant
extends StaticBody2D
const NORMAL_COLOR:Color=Color(1.0,1.0,1.0,1.0)
const HIT_COLOR:Color=Color(1.0,0.0,0.0,1.0)
@export var id:StringName
@export var level:Level=null
@export var init_direction:Vector2i
@export var hypnotized_direction:Vector2i
@export var direction:Vector2i
@export var effects:Node2D=Node2D.new()
@export var effect_offset:Vector2
@export var health:NumContained
@export var invulnerable:bool=false
@export var immune:Array[StringName]=[]
@export var sensitive:Array[StringName]=[]
@warning_ignore("int_as_enum_without_cast", "int_as_enum_without_match")
@export var team:GlobalConst.Team=-1
@export var hypnotized:bool=false
@export var helmet_offset:Vector2
@export var helmet:Helmet
@export var shield_offset:Vector2
@export var shield:Shield
@export var cd:NumContained
@export var cd_before:NumContained=NumContained.init_base(0.0)
@export var cd_after:NumContained=NumContained.init_base(0.0)
@export var cd_amplifier:NumModified=NumModified.init(1.0)
@export var detect_cd:NumContained=NumContained.init_from0(0.1)
@export var detectable:bool=true
@export var fliped:bool=false
@export var modulate_layers:ColorModified=ColorModified.init(Color(1.0,1.0,1.0,1.0),[])
@export var hypnotized_modulate:ColorModifier=load(GlobalConst.combatant_modulate_modifiers[&"hypnotize"])
@export var racial_rules:Array[RacialRules]
signal died
signal hypno
signal forgive_me
signal layer_update(layer:int)
func beg_for_mercy() -> void:
	forgive_me.emit()
func init() -> void:
	collision_layer=Height.NORMAL
	collision_mask=Height.PHANTOM
	direction=init_direction
func _init() -> void:
	died.connect(beg_for_mercy)
	hypno.connect(beg_for_mercy)
	health.on_floor.connect(_on_health_on_floor)
	modulate_layers.color_changed.connect(set_modulate_color)
func _ready() -> void:
	helmet_bind()
	shield_bind()
func ready() -> void:
	z_index=GlobalFunc.world_to_grid(position).y
	add_child(effects)
	effects.position=effect_offset
func helmet_bind() -> void:
	if (not is_instance_valid(helmet)) and has_node(^"Helmet") and $Helmet is Helmet:
		helmet=$Helmet
		helmet.tree_exiting.connect(_on_helmet_broken)
		helmet.owner_combatant=self
func shield_bind() -> void:
	if (not is_instance_valid(helmet)) and has_node(^"Shield") and $Shield is Shield:
		shield=$Shield
		shield.tree_exiting.connect(_on_shield_broken)
		shield.collision_layer=collision_layer
		shield.owner_combatant=self
func _on_helmet_broken() -> void:
	helmet.tree_exiting.disconnect(_on_helmet_broken)
	helmet=null
func _on_shield_broken() -> void:
	shield.tree_exiting.disconnect(_on_shield_broken)
	shield=null
func helmet_update(helmet_id:String) -> void:
	helmet.queue_free()
	helmet=Level.get_helmet(helmet_id)
	if helmet!=null:
		add_child(helmet)
func shield_update(shield_id:String) -> void:
	shield.queue_free()
	shield=Level.get_shield(shield_id)
	if shield!=null:
		add_child(shield)
func _process(delta: float) -> void:
	cd_update(delta)
func detect() -> bool:
	return true
func skill() -> void:
	pass
func cd_update(delta:float) -> void:
	if cd_after.is_on_floor():
		if cd.is_on_floor():
			if cd_before.is_in_cradle() and not cd_before.is_on_floor():
				cd_before.add(-delta*cd_amplifier.now)
			if detect_cd.is_on_floor():
				if detect():
					if cd_before.is_on_floor():
						cd.reset(1.0)
						skill()
						cd_before.reset(1.0)
						cd_after.reset(1.0)
				else:
					cd_before.reset(1.0)
				detect_cd.reset(1.0)
			elif detect_cd.is_in_cradle():
				detect_cd.add(-delta)
		elif cd.is_in_cradle():
			cd.add(-delta*cd_amplifier.now)
	elif cd_after.is_in_cradle():
		cd_after.add(-delta*cd_amplifier.now)
func take_damage(damage:float,type:StringName) -> void:
	if not (invulnerable or type in immune):
		if type in sensitive:
			die(true)
		elif is_instance_valid(helmet):
			var a:float=minf(damage,helmet.health.now)
			var b:float=damage-a
			if b>0.0:
				helmet.take_damage(a,type)
			take_damage_body(b,type)
		else:
			take_damage_body(damage,type)
func take_damage_body(damage:float,type:StringName) -> void:
	if not (invulnerable or type in immune):
		if type in sensitive:
			die(true)
		elif health.is_in_cradle():
			health.add(-damage)
			if has_node(^"Sprite2D") and ($Sprite2D is Sprite2D or $Sprite2D is AnimatedSprite2D):
				damage_visual_reaction($Sprite2D)
func apply_effects(new_e:Array[StatusEffect]) -> bool:
	var a:Array[Node]=effects.get_children()
	var p:bool=true
	var r:bool=false
	for j in new_e:
		p=true
		for i in a:
			if i is ActiveEffect:
				if i.id==j.id:
					if i.duration.now<j.duration:
						i.duration.change_base(j.duration)
						i.duration.reset(1.0)
						r=true
					p=false
					break
		if p:
			var k:ActiveEffect=j.activate()
			k.target=self
			for i in racial_rules:
				i.effect_process(k,self)
			k.apply()
			effects.add_child(k)
			r=true
	return r
@warning_ignore("unused_parameter")
func damage_visual_reaction(s:Node2D) -> void:
	s.self_modulate=HIT_COLOR
	await get_tree().create_timer(0.1).timeout
	s.self_modulate=NORMAL_COLOR
func _on_health_on_floor() -> void:
	die(true)
func die(spectacular:bool) -> void:
	death_whisper_silent()
	if spectacular:
		death_whisper_spectacular()
	queue_free()
func death_whisper_silent() -> void:
	died.emit()
func death_whisper_spectacular() -> void:
	pass
func betray() -> void:
	match team:
		GlobalConst.Team.ENEMY:
			team=GlobalConst.Team.FRIEND
		GlobalConst.Team.FRIEND:
			team=GlobalConst.Team.ENEMY
static func flip_int(b:bool) -> int:
	if b:
		return -1
	else:
		return 1
static func flip_Vector2(i:Vector2,b:bool) -> Vector2:
	var a:Vector2=Vector2(flip_int(b)*i.x,i.y)
	return a
func flip_helmet(b:bool) -> void:
	if is_instance_valid(helmet):
		helmet.position.x*=flip_int(b)
		var s:AnimatedSprite2D=helmet.get_node(^"AnimatedSprite2D")
		if s!=null:
			s.flip_h=b
			s.position.x*=flip_int(b)
func flip_shield(b:bool) -> void:
	if is_instance_valid(shield):
		shield.position.x*=flip_int(b)
		var s:AnimatedSprite2D=shield.get_node(^"AnimatedSprite2D")
		if s!=null:
			s.flip_h=b
			s.position.x*=flip_int(b)
func hypnotize() -> void:
	betray()
	hypno.emit()
	if not hypnotized:
		direction=hypnotized_direction
		modulate_layers.add(hypnotized_modulate)
	else:
		direction=init_direction
		modulate_layers.remove(hypnotized_modulate)
	fliped=direction.x*init_direction.x<0
	hypnotized=not hypnotized
	flip(fliped)
func flip(b:bool) -> void:
	if has_node(^"Sprite2D") and ($Sprite2D is Sprite2D or $Sprite2D is AnimatedSprite2D):
		$Sprite2D.flip_h=b
	flip_helmet(b)
	flip_shield(b)
	effects.position.x*=flip_int(b)
	if has_node(^"RayCast2Ds"):
		for i in $RayCast2Ds.get_children():
			if i is RayCast2D:
				i.target_position.x*=flip_int(b)
	if has_node(^"Area2Ds"):
		for i in $Area2Ds.get_children():
			if i is Area2D:
				i.position.x*=flip_int(b)
	for i in get_children():
		if i is RayCast2D:
			i.target_position.x*=flip_int(b)
		elif i is Area2D:
			i.position.x*=flip_int(b)
func set_layer(i:int) -> void:
	collision_layer=i
	layer_update.emit(i)
func set_modulate_color(c:Color) -> void:
	modulate=c
