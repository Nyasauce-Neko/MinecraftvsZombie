class_name WaveGenerator
extends Generator
@export var before_time:float=25.0
@export var between_time:float=30.0
@export var before_big_time:float=50.0
@export var angry_await_time:float=1.0
@export var angry_await_time_big:float=5.0
@export var cd:NumContained
@export var brainlight:NumTwin
@export var brainlight_init:int=50
@export var brainlight_step:int=12
@export var enemy_pool:Array[StringName]
@export var enemy_info:Array[CardData]=[]
@export var w:PackedFloat32Array=[]
@export var times:NumModified=NumModified.init(1.0,[])
@export var max_enemies:int=256
var rng:RandomNumberGenerator=RandomNumberGenerator.new()
@export var generated:Array[Combatant]=[]
@export var generated_count:int=0
@export var all:Array[Combatant]=[]
@export var flag:Vector2i=Vector2i(2,10):
	set(v):
		flag=v
		$CanvasLayer/Control/Label.text=str(now.x,"/",v.x)
		$CanvasLayer/Control/TextureProgressBar.max_value=v.y
@export var now:Vector2i=Vector2i(0,0):
	set(v):
		now=v
		$CanvasLayer/Control/Label.text=str(v.x,"/",flag.x)
		$CanvasLayer/Control/TextureProgressBar.value=v.y
func init() -> void:
	cd=NumContained.init_base(before_time)
	brainlight=NumTwin.init(brainlight_init)
func _enter_tree() -> void:
	for i in generated:
		i.hypno.connect(_on_soldier_died)
		i.died.connect(_on_soldier_died)
func _on_soldier_died():
	var a:Array[Combatant]=[]
	for i in generated:
		if i.forgive_me.is_connected(_on_soldier_died):
			i.forgive_me.disconnect(_on_soldier_died)
		if is_instance_valid(i) and GlobalFunc.is_enemy(i,GlobalConst.Team.FRIEND):
			a.append(i)
			i.forgive_me.connect(_on_soldier_died)
	generated=a
func get_cost() -> void:
	var d:CardData
	for i in enemy_pool:
		if GlobalConst.card_data.has(i):
			d=load(GlobalConst.card_data[i])
			enemy_info.append(d)
		else:
			enemy_info.append(null)
func generate_prepare() -> void:
	w=[]
	if enemy_info.is_empty():
		get_cost()
	var s:int
	for i in enemy_info:
		if i.cost>=0:
			if int(brainlight.now)-i.cost<0:
				w.append(0)
			else:
				w.append((2*i.cost*brainlight.base+brainlight.now**2)*(i.cost+brainlight.now))
		else:
			w.append(0)
	s=enemy_pool.size()
	if w.size()>s:
		w.resize(s)
func generate_soldier() -> bool:
	generate_prepare()
	var i:int=rng.rand_weighted(w)
	if i<0:
		return false
	var r:String=enemy_pool.get(i)
	var c:int=enemy_info.get(i).cost
	var l:int=randi_range(1,level.map_scene.terrain.size())
	@warning_ignore("narrowing_conversion")
	c=level.map_scene.terrain[l-1].cost_modifier.operation(c)
	var b:bool=c<=brainlight.now
	if b:
		var z:Zombie=level.set_zombie_line(r,l)
		if z!=null:
			generated.append(z)
			brainlight.now-=c
			z.forgive_me.connect(_on_soldier_died)
	return b
func generate_wave() -> void:
	for i in generated:
		if is_instance_valid(i) and i.forgive_me.is_connected(_on_soldier_died):
			i.forgive_me.disconnect(_on_soldier_died)
	generated=[]
	generated_count=0
	var c:int
	var f:int
	brainlight.reset(1.0)
	for i in range(int(times.now)):
		c=0
		f=0
		while c>=0 and c<=max_enemies and f<=10:
			if generate_soldier():
				c+=1
				generated_count+=1
				f=0
			else:
				f+=1
		brainlight.reset(1.0)
func _process(delta: float) -> void:
	if is_instance_valid(level) and not finished:
		if cd.is_on_floor():
			if started:
				if now.x<flag.x or hard_b_extra:
					if now.y<flag.y-1:
						generate_wave()
						brainlight.base+=brainlight_step
						brainlight.reset(1.0)
						now.y+=1
						if now.y>=flag.y:
							cd.change_base(before_big_time)
						cd.reset()
					else:
						now.x+=1
						var a:Modifier=MultiModifier.init(3.0)
						times.add_modifier(a)
						generate_wave()
						times.remove_modifier(a)
						now.y+=1
						cd.change_base(between_time)
						cd.reset()
						if now.x>=flag.x:
							if hard_b and not hard_b_extra:
								hard_b_extra=true
							else:
								finished=true
								all=[]
								for i in level.battle_node.get_children():
									if i is Combatant:
										if GlobalFunc.is_enemy(i,GlobalConst.Team.FRIEND):
											i.died.connect(finish)
											i.hypno.connect(finish)
					angry=false
					return
			else:
				cd.change_base(between_time)
				now.y=0
				started=true
				return
		elif cd.is_in_cradle():
			cd.add(-delta)
			if (not angry) and generated.size()!=0:
				if now.y==flag.y:
					if 0==generated.size() and cd.now>5:
						cd.set_value(angry_await_time_big)
						angry=true
				elif 1-float(generated.size())/float(generated_count)+0.5*cd.get_percentage()>1 and cd.now>1:
					cd.set_value(angry_await_time)
					angry=true
			if now.y==flag.y and cd.get_percentage()<0.5:
				now.y=0
			return
func finish() -> void:
	var b:bool=true
	if finished:
		all=[]
		for i in level.battle_node.get_children():
			if i is Combatant:
				if GlobalFunc.is_enemy(i,GlobalConst.Team.FRIEND):
					all.append(i)
					b=false
		if b:
			level.victory()
func _on_started() -> void:
	$CanvasLayer/Control.visible=true
func hard_visual_update(theme:String) -> void:
	if is_inside_tree():
		if GlobalConst.wave_generator_backgrounds.has(theme):
			$CanvasLayer/Control/TextureProgressBar.texture_under=load(GlobalConst.wave_generator_backgrounds[theme])
		if GlobalConst.wave_generator_progresses.has(theme):
			$CanvasLayer/Control/TextureProgressBar.texture_progress=load(GlobalConst.wave_generator_progresses[theme])
		if GlobalConst.wave_generator_label_settings.has(theme):
			$CanvasLayer/Control/Label.label_settings=load(GlobalConst.wave_generator_label_settings[theme])
func _ready() -> void:
	hard_visual_check()
