class_name Producer
extends Plant
func produce(supply_id:StringName,produce_offset:Vector2) -> Supply:
	if GlobalConst.supply_scenes.has(supply_id):
		var supply:Supply=load(GlobalConst.supply_scenes[supply_id]).instantiate()
		supply.init()
		supply.level=level
		supply.z_index=level.height+1
		supply.position=position+flip_Vector2(produce_offset,fliped)
		supply.animation_original_pos=position
		supply.value*=flip_int(hypnotized)
		level.battle_node.add_child(supply)
		return supply
	else:
		return null
