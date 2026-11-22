class_name Bucket
extends Helmet
func _init() -> void:
	self.id=&"mvz:bucket"
	self.health=NumContained.init_base(1100)
	super._init()
