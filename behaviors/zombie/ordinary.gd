class_name Ordinary
extends Destroyer
func init() -> void:
	self.id=&"mvz:ordinary"
	self.health=NumContained.init_base(200)
	self.speed=NumModified.init(20.0)
	self.effect_offset=Vector2(12,-80)
	self.helmet_offset=Vector2(12,-60)
	self.shield_offset=Vector2(-30,0)
	super.init()
	self.damage=20
	self.cd=NumContained.init_base(0.2)
func ready() -> void:
	super.ready()
	hand.collision_mask=Height.HAND
func _ready() -> void:
	super._ready()
	$Sprite2D.animation=&"walk"
	$Sprite2D.play()
func animation_change(b:bool) -> void:
	if b:
		$Sprite2D.animation=&"attack"
	else:
		$Sprite2D.animation=&"walk"
