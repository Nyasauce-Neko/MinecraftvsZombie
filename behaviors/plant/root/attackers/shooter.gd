class_name Shooter
extends Attacker
func shoot(bullet_id:StringName,fire_offset:Vector2,bulletmotion:Vector2) -> Projectile:
	if GlobalConst.bullet_scenes.has(bullet_id):
		var bullet:Projectile=load(GlobalConst.bullet_scenes[bullet_id]).instantiate()
		bullet.init()
		bullet.level=level
		bullet.z_index=level.height+1
		bullet.position=position+flip_Vector2(fire_offset,fliped)
		bullet.motion=flip_Vector2(bulletmotion,fliped)
		bullet.team=self.team
		level.battle_node.add_child(bullet)
		return bullet
	else:
		return null
func bullet_randomize(weight:PackedFloat32Array) -> int:
		var r:RandomNumberGenerator=RandomNumberGenerator.new()
		return r.rand_weighted(weight)
