class_name DeterminationLine
extends Area2D
@export var level:Level
@export var distance:int=0:
	set(v):
		set_distance(v)
		distance=v
@export var line:WorldBoundaryShape2D
func _init() -> void:
	collision_layer=Height.ALL
	collision_mask=Height.ALL
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)
@warning_ignore("unused_parameter")
func _on_body_entered(body:Node2D) -> void:
	pass
@warning_ignore("unused_parameter")
func _on_body_exited(body:Node2D) -> void:
	pass
@warning_ignore("unused_parameter")
func _on_area_entered(area:Area2D) -> void:
	pass
@warning_ignore("unused_parameter")
func _on_area_exited(area:Area2D) -> void:
	pass
func set_distance(d:int) -> void:
	if is_instance_valid(line):
		line.distance=GlobalConst.TILE_SIZE*d
func _ready() -> void:
	set_distance(distance)
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	position+=Vector2(0.0,0.0)
