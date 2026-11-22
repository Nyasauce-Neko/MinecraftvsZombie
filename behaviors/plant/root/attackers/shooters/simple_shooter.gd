class_name SimpleShooter
extends Shooter
var bullet_type:StringName
var bullet_offset:Vector2=Vector2(36.0,-6.0)
var bullet_motion:Vector2=Vector2(400,0.0)
var bullet_height:int=Height.MEDIUM
func skill() -> void:
	var b:Projectile=shoot(bullet_type,bullet_offset,bullet_motion)
	other_bullet_effects(b)
func other_bullet_effects(bullet:Projectile) -> void:
	if is_instance_valid(bullet):
		bullet.collision_mask=bullet_height
