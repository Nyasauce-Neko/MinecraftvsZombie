class_name Pea
extends Projectile
@export var left_torchwood:bool=true
func init() -> void:
	super.init()
	self.id=&"mvz:pea"
	self.damage=20
	self.piercing=false
	self.effects=[]
func heat() -> void:
	var r:FirePea0=FirePea0.from_pea(self)
	r.direction_align(0.0)
	if is_instance_valid(r):
		level.battle_node.add_child(r)
		queue_free()
