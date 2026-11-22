class_name SpeedEffects
extends ActiveEffect
@export var modifier:Modifier=Modifier.init(0.0)
func animation_check() -> AnimatedSprite2D:
	var n:Node
	if target.has_node(^"Sprite2D"):
		n=target.get_node(^"Sprite2D")
		if n is AnimatedSprite2D:
			return n
	return null
func apply() -> void:
	var a:NumModified=target.cd_amplifier
	if not modifier in a.modifiers:
		a.add_modifier(modifier)
	if target is Zombie:
		var b:NumModified=target.speed
		if not modifier in b.modifiers:
			b.add_modifier(modifier)
	var s:AnimatedSprite2D=animation_check()
	if is_instance_valid(s):
		s.speed_scale=target.cd_amplifier.now
func clear() -> void:
	var a:NumModified=target.cd_amplifier
	if modifier in a.modifiers:
		a.remove_modifier(modifier)
	if target is Zombie:
		var b:NumModified=target.speed
		if modifier in b.modifiers:
			b.remove_modifier(modifier)
	var s:AnimatedSprite2D=animation_check()
	if is_instance_valid(s):
		s.speed_scale=target.cd_amplifier.now
