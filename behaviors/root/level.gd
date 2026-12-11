class_name Level
extends Node2D
enum LevelType{I_PLANT,I_ZOMBIE}
enum SlotType{NORMAL,CONVEYOR}
@export var level_name:StringName
@export var length:int
@export var height:int
@export var sunlight:int=50:
	set(value):
		sunlight=value
		sunlight_changed.emit(sunlight)
@export var auto_pickup:bool=false
@export var scene_preset:StringName
@export var level_type:LevelType
@export var slot_type:SlotType
@export var battle_node:Node2D
@export var boundary_node:Boundary
@export var selected_card:Card
@export var generator:Generator
@export var generator_type:StringName
@export var sun:Sun
@export var place_checker:PlaceChecker
@export var red_line:RedLine
@export var defeat_line:DefeatLine
@export var end:bool=false
@export var map_scene:MapScene
@export var purple_base_plant:Plant
@export var hard_a:bool=false:
	set(v):
		hard_a=v
		generator.hard_a=v
@export var hard_b:bool=false:
	set(v):
		hard_b=v
		generator.hard_b=v
func init() -> void:
	pass
signal sunlight_changed(new:int)
signal card_select_rejected(n:int)
func _on_sunlight_collected(amount:int) -> void:
	sunlight+=amount
func _on_card_selected(c:Card) -> void:
	card_select_rejected.emit(c.number)
	selected_card=c
func _input(event: InputEvent) -> void:
	var pos:Vector2i=GlobalFunc.world_to_grid(get_local_mouse_position())
	var s:bool=false
	if is_instance_valid(selected_card) and is_instance_valid(selected_card.data):
		if event is InputEventMouseButton:
			if event.is_pressed():
				match event.button_index:
					MOUSE_BUTTON_LEFT:
						if area_check(pos):
							if selected_card is Spade:
								var plant:Plant=place_checker.plant_filter()
								if is_instance_valid(plant) and plant.team==GlobalConst.Team.FRIEND:
									plant.die(false)
								selected_card.selected=false
							elif terrain_check(pos):
								match selected_card.data.type:
									GlobalConst.Type.PLANT:
										if selected_card.data.terrain_limit==GlobalConst.TerrainLimit.PURPLE:
											s=is_instance_valid(set_purple(selected_card.id,pos,purple_base_plant,selected_card.selected_card.hypnotized))
										else:
											s=is_instance_valid(set_plant(selected_card.id,pos,selected_card.hypnotized))
									GlobalConst.Type.ZOMBIE:
										s=is_instance_valid(set_zombie(selected_card.id,pos,selected_card.hypnotized))
									GlobalConst.Type.BULLET:
										s=is_instance_valid(set_bullet(selected_card.id,pos,GlobalConst.Team.FRIEND))
									GlobalConst.Type.SUPPLY:
										s=is_instance_valid(set_supply(selected_card.id,pos))
									_:
										s=false
								var c:Card=selected_card
								if s:
									c.cd.reset(1.0)
									sunlight-=c.data.cost
								c.selected=false
func cancel() -> void:
	selected_card=null
func area_check(pos:Vector2i) -> bool:
	if pos.x<=0 or pos.y<=0 or pos.x>length or pos.y>height:
		return false
	else:
		return true
func terrain_check(pos:Vector2i) -> bool:
	if not area_check(pos):
		return false
	var place:GlobalConst.Terrain=map_scene.terrain[pos.y-1].terrain[pos.x-1]
	if place==GlobalConst.Terrain.ALLOW or selected_card.data.terrain_limit==GlobalConst.TerrainLimit.NONE:
		return true
	elif place==GlobalConst.Terrain.DENY:
		return false
	var t:bool
	var l:GlobalConst.TerrainLimit=selected_card.data.terrain_limit
	var a:Array[Plant]=place_checker.get_overlapping_plants()
	for i in a:
		if l==GlobalConst.TerrainLimit.PURPLE and i.id in selected_card.data.base_id.keys() and (i.team==selected_card.data.team)!=(selected_card.data.base_id[i.id]):
			purple_base_plant=i
			return true
		if selected_card.data.plant_type!=GlobalConst.PlantType.NONE and i.plant_type==selected_card.data.plant_type:
			return false
		if selected_card.data.terrain_override_admit and i.plant_type==GlobalConst.PlantType.SUPPORT:
			place=i.terrain_override
	t=not((l==GlobalConst.TerrainLimit.GRASS and place==GlobalConst.Terrain.WATER) or (l==GlobalConst.TerrainLimit.WATER and place==GlobalConst.Terrain.GRASS))
	return t
func set_plant(id:StringName,pos:Vector2i,hypnotize:bool) -> Plant:
	if not GlobalConst.plant_scenes.has(id):
		LogMsg.output(GlobalFunc.translate(&"log.error.level.unknown_id.plant").format({"id":id}),LogMsg.MsgType.ERROR)
		return
	if pos.x==0:
		for i in range(1,length+1):
			set_plant(id,Vector2i(i,pos.y),hypnotize)
		return
	if pos.y==0:
		for i in range(1,height+1):
			set_plant(id,Vector2i(pos.x,i),hypnotize)
		return
	if area_check(pos):
		var plant:Plant=load(GlobalConst.plant_scenes[id]).instantiate()
		plant.init()
		plant.scene_file_path=""
		plant.level=self
		plant.grid_pos=pos
		battle_node.add_child(plant)
		plant.ready()
		if hypnotize:
			plant.hypnotize()
		return plant
	else:
		return
func set_zombie(id:StringName,pos:Vector2i,hypnotize:bool) -> Zombie:
	if not GlobalConst.zombie_scenes.has(id):
		LogMsg.output(GlobalFunc.translate(&"log.error.level.unknown_id.zombie").format({"id":id}),LogMsg.MsgType.ERROR)
		return
	if pos.x==0:
		for i in range(1,length+1):
			set_zombie(id,Vector2(i,pos.y),hypnotize)
		return
	if pos.y==0:
		for i in range(1,height+1):
			set_zombie(id,Vector2(pos.x,i),hypnotize)
		return
	if area_check(pos):
		var zombie:Zombie=load(GlobalConst.zombie_scenes[id]).instantiate()
		zombie.init()
		zombie.scene_file_path=""
		zombie.level=self
		zombie.position=GlobalFunc.grid_to_world(pos)
		battle_node.add_child(zombie)
		zombie.ready()
		if hypnotize:
			zombie.hypnotize()
		return zombie
	else:
		return
func set_bullet(id:StringName,pos:Vector2i,team:GlobalConst.Team) -> Projectile:
	if not GlobalConst.bullet_scenes.has(id):
		LogMsg.output(GlobalFunc.translate(&"log.error.level.unknown_id.bullet").format({"id":id}),LogMsg.MsgType.ERROR)
		return
	if pos.x==0:
		for i in range(1,length+1):
			set_bullet(id,Vector2(i,pos.y),team)
		return
	if pos.y==0:
		for i in range(1,height+1):
			set_bullet(id,Vector2(pos.x,i),team)
		return
	if area_check(pos):
		var bullet:Projectile=load(GlobalConst.bullet_scenes[id]).instantiate()
		bullet.scene_file_path=""
		bullet.level=self
		bullet.position=GlobalFunc.grid_to_world(pos)
		battle_node.add_child(bullet)
		return bullet
	else:
		return
func set_supply(id:StringName,pos:Vector2i) -> Supply:
	if not GlobalConst.supply_scenes.has(id):
		LogMsg.output(GlobalFunc.translate(&"log.error.level.unknown_id.supply").format({"id":id}),LogMsg.MsgType.ERROR)
		return
	if pos.x==0:
		for i in range(1,length+1):
			set_supply(id,Vector2(i,pos.y))
		return
	if pos.y==0:
		for i in range(1,height+1):
			set_supply(id,Vector2(pos.x,i))
		return
	if area_check(pos):
		var supply:Supply=load(GlobalConst.supply_scenes[id]).instantiate()
		supply.scene_file_path=""
		supply.level=self
		supply.position=GlobalFunc.grid_to_world(pos)
		battle_node.add_child(supply)
		return supply
	else:
		return
func set_zombie_line(id:StringName,line:int) -> Zombie:
	if not GlobalConst.zombie_scenes.has(id):
		LogMsg.output(GlobalFunc.translate(&"log.error.level.unknown_id.zombie"),LogMsg.MsgType.ERROR)
		return
	if line<0 or line>height:
		return
	if line==0:
		for i in range(1,height+1):
			set_zombie_line(id,i)
		return
	var zombie:Zombie=load(GlobalConst.zombie_scenes[id]).instantiate()
	
	zombie.scene_file_path=""
	zombie.level=self
	zombie.position=GlobalFunc.grid_to_world(Vector2i(length+2,line))+Vector2(GlobalConst.TILE_SIZE/16.0*randf(),0.0)
	battle_node.add_child(zombie)
	return zombie
@warning_ignore("unused_parameter")
func set_imitator(type:GlobalConst.Type,id:StringName,pos:Vector2i) -> void:
	pass
func set_purple(id:StringName,pos:Vector2i,replace:Plant,hypnotize:bool) -> Plant:
	if not GlobalConst.plant_scenes.has(id):
		print("Unknown Plant ID:{id}".format({"id":id}))
		return
	if area_check(pos):
		var plant:Plant=load(GlobalConst.plant_scenes[id]).instantiate()
		plant.scene_file_path=""
		plant.level=self
		plant.grid_pos=pos
		battle_node.add_child(plant)
		if hypnotize:
			plant.hypnotize()
		replace.queue_free()
		return plant
	else:
		return
static func get_plant(id:StringName) -> Plant:
	if GlobalConst.plant_scenes.has(id):
		return load(GlobalConst.plant_scenes[id]).instantiate()
	else:
		print("Unknown Plant ID:{id}".format({"id":id}))
		return
static func get_zombie(id:StringName) -> Zombie:
	if GlobalConst.zombie_scenes.has(id):
		return load(GlobalConst.zombie_scenes[id]).instantiate()
	else:
		return
static func get_helmet(id:StringName) -> Helmet:
	var h:Helmet=null
	if GlobalConst.helmet_scenes.has(id):
		h=load(GlobalConst.helmet_scenes[id]).instantiate()
	return h
static func get_shield(id:StringName) -> Shield:
	var s:Shield=null
	if GlobalConst.shield_scenes.has(id):
		s=load(GlobalConst.shield_scenes[id]).instantiate()
	return s
func _ready() -> void:
	if not is_instance_valid(map_scene) and GlobalConst.map_scenes.has(scene_preset):
		map_scene=load(GlobalConst.map_scenes[scene_preset]).instantiate()
		map_scene.init()
		map_scene.level=self
		map_scene.set_level()
		add_child(map_scene)
		if not is_instance_valid(sun):
			sun=load(GlobalConst.SUN).instantiate()
			sun.name=&"Sun"
			sun.level=self
			add_child(sun)
			sun.position=GlobalFunc.grid_to_world(Vector2i(0,height+1))
		map_scene.weather_changed.connect(sun.supply_check)
		map_scene.weather_changed.emit(map_scene.weather)
	if has_node(^"PlaceChecker") and $PlaceChecker is PlaceChecker:
		place_checker=$PlaceChecker
	else:
		place_checker=load(GlobalConst.PLACE_CHECKER).instantiate()
		place_checker.name=&"PlaceChecker"
		place_checker.level=self
		add_child(place_checker)
	if has_node(^"Boundary") and $Boundary is Boundary:
		boundary_node=$Boundary
	else:
		boundary_node=load(GlobalConst.BOUNDARY).instantiate()
		boundary_node.name=&"Boundary"
		add_child(boundary_node)
	boundary_node.setup(length,height)
	boundary_node.level=self
	var provider:CanvasLayer
	if has_node(^"SlotBase") and $SlotBase is CanvasLayer:
		provider=$SlotBase
	else:
		provider=load(GlobalConst.item_provider[slot_type]).instantiate()
		add_child(provider)
	if slot_type==SlotType.NORMAL:
		provider.get_node(^"PlantSlots/Indicator")._on_sunlight_changed(sunlight)
	for i in provider.get_node(^"PlantSlots").get_children():
		if i is Card:
			i.info.connect(_on_card_selected)
			i.canceled.connect(cancel)
			card_select_rejected.connect(i.rejection)
			sunlight_changed.connect(i._on_sunlight_changed)
		sunlight_changed.emit(sunlight)
	generator_set()
	if has_node(^"Battle"):
		battle_node=$Battle
	else:
		battle_node=Node2D.new()
		battle_node.name=&"Battle"
		add_child(battle_node)
	for i in battle_node.get_children():
		if i is GPUParticles2D:
			i.finished.connect(queue_free)
	if has_node(^"DefeatLine") and $DefeatLine is DefeatLine:
		defeat_line=$DefeatLine
	else:
		defeat_line=load(GlobalConst.DEFEAT_LINE).instantiate()
		add_child(defeat_line)
		defeat_line.distance=-2
	defeat_line.level=self
	if has_node(^"RedLine") and $RedLine is RedLine:
		red_line=$RedLine
	else:
		red_line=load(GlobalConst.RED_LINE).instantiate()
		add_child(red_line)
	red_line.level=self
func generator_set() -> void:
	if has_node(^"Generator") and $Generator is Generator:
		generator=$Generator
	else:
		if GlobalConst.generators.has(generator_type):
			generator=load(GlobalConst.generators[generator_type]).instantiate()
		else:
			generator=load(GlobalConst.generators[&"mvz:empty"]).instantiate()
		generator.init()
		add_child(generator)
	generator.level=self
func victory() -> void:
	if not end:
		end=true
		print("victory")
func defeat() -> void:
	if not end:
		end=true
		print("defeat")
		get_tree().paused=true
func tea_time_break() -> void:
	var s:String=SaveRWHead.root.path_join("levels")
	if not DirAccess.dir_exists_absolute(s):
		DirAccess.make_dir_recursive_absolute(s)
	ResourceSaver.save(SaveRWHead.pack(self),(s.path_join(level_name))+".tscn")
