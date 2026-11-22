class_name RedLine
extends DeterminationLine
@export var active:bool
func _ready() -> void:
	var s:Shape2D=$CollisionShape2D.shape
	if s is WorldBoundaryShape2D:
		line=s
	super._ready()
