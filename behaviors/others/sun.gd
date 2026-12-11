class_name Sun
extends Node2D
@export var level:Level
@export var cd:NumContained=NumContained.init_base(5)
@export var supply:String="mvz:sunlight"
func _process(delta: float) -> void:
	if cd.is_on_floor():
		if GlobalConst.supply_scenes.has(supply):
			var s:Supply=load(GlobalConst.supply_scenes[supply]).instantiate()
			s.init()
			s.level=level
			level.battle_node.add_child(s)
			s.reparent(level.battle_node)
			s.animation_original_pos=position
		cd.reset()
	elif cd.is_in_cradle(true,false):
		cd.add(-delta)
func _ready() -> void:
	$AnimatedSprite2D.frame=0
	$AnimatedSprite2D.play("default")
func supply_check(w:MapScene.Weather) -> void:
	if w in MapScene.DOUBLE_SUNLIGHT:
		supply="mvz:big_sunlight"
	elif w in MapScene.NO_SUNLIGHT:
		supply=""
	else:
		supply="mvz:sunlight"
