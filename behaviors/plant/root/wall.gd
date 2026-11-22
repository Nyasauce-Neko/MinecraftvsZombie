class_name Wall
extends Plant
const crack_value:Array[float]=[1.0,0.75,0.5,0.25,0.0]
func init() -> void:
	super.init()
	self.health=NumContained.init_base(4000)
func take_damage_body(damage:float,type:StringName) -> void:
	super.take_damage_body(damage,type)
	var a=health.get_percentage()
	if has_node(^"Sprite2D"):
		for i in range(crack_value.size()-1):
			if a<=crack_value[i] and a>crack_value[i+1]:
				$Sprite2D.frame=i
				break
