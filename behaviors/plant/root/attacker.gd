class_name Attacker
extends Plant
@export var ray_targets:Dictionary[RayCast2D,TargetArray]={}
@export var area_targets:Dictionary[Area2D,TargetArray]={}
@export var undetectable_ray_targets:Dictionary[RayCast2D,TargetArray]={}
@export var undetectable_area_targets:Dictionary[Area2D,TargetArray]={}
func ray_detecting(ray:RayCast2D,allow_undetectable:bool) -> bool:
	if ray==null:
		return false
	else:
		ray.clear_exceptions()
		while true:
			ray.force_raycast_update()
			if ray.is_colliding():
				var i=ray.get_collider()
				if i is Combatant:
					if GlobalFunc.is_enemy(i,team):
						if (i.detectable or allow_undetectable):
							ray_targets[ray]=TargetArray.init([i])
							return true
						else:
							undetectable_ray_targets[ray]=TargetArray.init([i])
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
				if GlobalFunc.is_enemy(i,team):
					if (i.detectable or allow_undetectable):
						a.append(i)
					else:
						ua.append(i)
		area_targets[area]=TargetArray.init(a)
		if ua.size()!=0:
			undetectable_area_targets[area]=TargetArray.init(ua)
		return a.size()!=0
