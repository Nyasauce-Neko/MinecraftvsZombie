class_name Boundary
extends Area2D
@export var level:Level
@export var already_setup:bool=false
func setup(length:int,height:int) -> void:
	$RightBorder.shape.distance=GlobalConst.TILE_SIZE*(-length-2)
	$LeftBorder.shape.distance=GlobalConst.TILE_SIZE*(-2)
	$TopBorder.shape.distance=GlobalConst.TILE_SIZE*(-1)
	$BottomBorder.shape.distance=GlobalConst.TILE_SIZE*(-height-1)
	already_setup=true
func _on_body_entered(body:Node2D) -> void:
	if already_setup and body is Combatant and body.level==level:
		body.die(false)
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	position+=Vector2(0,0)
func _init() -> void:
	collision_mask=Height.ALL
	collision_layer=Height.ALL
