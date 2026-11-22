class_name PlaceChecker
extends Area2D
enum ClickPosition{TOP,MIDDLE,BOTTOM}
const AREA:int=20
@export var level:Level
@export var grid_pos:Vector2i:
	set(v):
		if v!=grid_pos:
			grid_pos=v
		if is_instance_valid(level) and level.area_check(v):
			place_check(v)
@export var click_position:ClickPosition
func _init() -> void:
	collision_layer=Height.PHANTOM
	collision_mask=Height.ALL
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	var mouse_pos:Vector2=level.get_local_mouse_position()
	var g_p:Vector2i=GlobalFunc.world_to_grid(mouse_pos)
	grid_pos=g_p
	position=GlobalFunc.grid_to_world(grid_pos)
	if position.y>mouse_pos.y+AREA:
		click_position=ClickPosition.BOTTOM
	elif position.y<mouse_pos.y-AREA:
		click_position=ClickPosition.TOP
	else:
		click_position=ClickPosition.MIDDLE
func get_overlapping_plants() -> Array[Plant]:
	var a:Array[Plant]=[]
	for i in get_overlapping_bodies():
		if i is Plant:
			if i.grid_pos==grid_pos:
				a.append(i)
	return a
func get_overlapping_plants_sorted() -> Array[Plant]:
	var r:Array[Plant]=get_overlapping_plants()
	r.sort_custom(overlapping_plants_sort_condition)
	return r
func overlapping_plants_sort_condition(a:Plant,b:Plant) -> bool:
	return a.get_index()<b.get_index()
func plant_filter() -> Plant:
	var a:Array[Plant]=get_overlapping_plants_sorted()
	var occupy:Plant=null
	var support:Plant=null
	var protect:Plant=null
	var hovering:Plant=null
	var r:Plant=null
	for i in a:
		if i.team==GlobalConst.Team.FRIEND:
			match i.plant_type:
				GlobalConst.PlantType.OCCUPY:
					occupy=i
				GlobalConst.PlantType.SUPPORT:
					support=i
				GlobalConst.PlantType.PROTECT:
					protect=i
				GlobalConst.PlantType.HOVERING:
					hovering=i
	match click_position:
		ClickPosition.TOP:
			if is_instance_valid(hovering):
				r=hovering
			else:
				if is_instance_valid(occupy):
					r=occupy
				else:
					r=support
		ClickPosition.MIDDLE:
			if is_instance_valid(occupy):
				r=occupy
			else:
				r=support
		ClickPosition.BOTTOM:
			if is_instance_valid(protect):
				r=protect
			else:
				if is_instance_valid(occupy):
					r=occupy
				else:
					r=support
	return r
func _ready() -> void:
	place_check(grid_pos)
func place_check(v:Vector2i) -> void:
	if is_instance_valid(level):
		visible=level.area_check(v) and is_instance_valid(level.selected_card)
		if is_inside_tree() and visible:
			if level.selected_card is Spade:
				$AnimatedSprite2D.frame=2
			else:
				$AnimatedSprite2D.frame=int(level.terrain_check(v))
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed():
			place_check(grid_pos)
