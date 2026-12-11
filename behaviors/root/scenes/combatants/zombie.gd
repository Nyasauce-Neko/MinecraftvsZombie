class_name Zombie
extends Combatant
@export var speed:NumModified
@export var eating_modifier:Modifier=MultiModifier.init(0.0)
func _physics_process(delta: float) -> void:
	position+=direction*speed.now*delta
func init() -> void:
	team=GlobalConst.Team.ENEMY
	init_direction=Vector2i.LEFT
	hypnotized_direction=Vector2i.RIGHT
	super.init()
