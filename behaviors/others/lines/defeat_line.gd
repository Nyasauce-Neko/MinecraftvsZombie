class_name DefeatLine
extends DeterminationLine
func _on_body_entered(body:Node2D) -> void:
	if body is Combatant:
		if GlobalFunc.is_enemy(body,GlobalConst.Team.FRIEND):
			level.defeat()
func _ready() -> void:
	var s:Shape2D=$CollisionShape2D.shape
	if s is WorldBoundaryShape2D:
		line=s
	super._ready()
