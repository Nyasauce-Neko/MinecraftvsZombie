class_name Attacker
extends Plant
@export var ray_targets:Dictionary[RayCast2D,Combatant]={}
@export var area_targets:Dictionary[Area2D,TargetArray]={}
@export var undetectable_ray_targets:Dictionary[RayCast2D,Combatant]={}
@export var undetectable_area_targets:Dictionary[Area2D,TargetArray]={}
func ray_detecting(ray:RayCast2D,allow_undetectable:bool) -> bool:
	if ray==null:
		return false
	else:
		ray_targets[ray]=null
		ray.clear_exceptions()
		while true:
			ray.force_raycast_update()
			if ray.is_colliding():
				var i=ray.get_collider()
				if i is Combatant:
					if ray_filter(i):
						if (allow_undetectable or i.detectable):
							ray_targets[ray]=i
							return true
						else:
							undetectable_ray_targets[ray]=i
				ray.add_exception(i)
			else:
				return false
		return false
func area_detecting(area:Area2D,allow_undetectable:bool) -> bool:
	if area==null:
		return false
	else:
		var a:Array[Combatant]=[]
		var ua:Array[Combatant]=[]
		for i in area.get_overlapping_bodies():
			if i is Combatant:
				if area_filter(i):
					if (allow_undetectable or i.detectable):
						a.append(i)
					else:
						ua.append(i)
		area_targets[area]=TargetArray.init(a)
		if ua.size()!=0:
			undetectable_area_targets[area]=TargetArray.init(ua)
		return a.size()!=0
func ray_filter(body:Combatant) -> bool:
	return GlobalFunc.is_enemy(body,team)
func area_filter(body:Combatant) -> bool:
	return GlobalFunc.is_enemy(body,team)
