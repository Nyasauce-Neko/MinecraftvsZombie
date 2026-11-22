class_name Card
extends Button
@export var id:StringName:
	set(v):
		id=v
		if GlobalConst.card_data.has(id):
			data=load(GlobalConst.card_data[id])
			if is_instance_valid(data):
				data_reload()
		else:
			data=CardData.new()
			if is_instance_valid(data):
				data_reload()
		picture_reload()
@export var data:CardData
@export var cd:NumContained
@export var sunlight:int
@export var selected:bool=false:
	set(v):
		if not unavailable:
			if not is_inside_tree():
				await ready
			if v:
				$CardBase.modulate=Color(1.0,0.6,0.8)
				info.emit(self)
			else:
				$CardBase.modulate=Color(1.0,1.0,1.0)
				canceled.emit()
			selected=v
		else:
			selected=false
@export var unavailable:bool:
	set(v):
		disabled=v
		if v:
			selected=false
		if not is_inside_tree():
			await ready
		$CDAnchor.visible=v
		if v:
			$CardBase.modulate=Color(0.8,0.6,1.0)
		else:
			$CardBase.modulate=Color(1.0,1.0,1.0)
		unavailable=v
@export var number:int
@export var hypnotized:bool=false
signal info(c:Card)
signal canceled()
func rejection(n:int) -> void:
	if number!=n:
		selected=false
func reload() -> void:
	if GlobalConst.card_data.has(id):
		data=load(GlobalConst.card_data[id]).duplicate()
		data.property_changed.connect(data_reload)
		data_reload()
	picture_reload()
func picture_reload() -> void:
	if is_inside_tree():
		if GlobalConst.pictures.has(id):
			$CardBase/Content.texture=load(GlobalConst.pictures[id])
func data_reload() -> void:
	if data.cd_from0:
		cd=NumContained.init_from0(data.cd_time)
	else:
		cd=NumContained.init_base(data.cd_time)
	cd.updated.connect(cd_check)
	if is_inside_tree():
		$CardBase/Cost.text=str(data.cost)
		if GlobalConst.card_rarity_pictures.size()>data.rarity:
			$CardBase.texture=load(GlobalConst.card_rarity_pictures[data.rarity])
		if GlobalConst.card_rarity_titles.size()>data.rarity:
			$CardBase/Title.texture=load(GlobalConst.card_rarity_titles[data.rarity])
func cd_check() -> void:
	cd.set_range($CDAnchor/CoolDown,true)
	if cd.is_in_cradle() and (not cd.is_on_floor()):
		unavailable=true
	elif (not selected) and sunlight>=data.cost:
		unavailable=false
func _on_sunlight_changed(n:int) -> void:
	sunlight=n
	unavailable=not(sunlight_check() and is_instance_valid(cd) and cd.is_on_floor())
func sunlight_check() -> bool:
	if not is_instance_valid(data):
		return true
	var r:bool=sunlight>=data.cost
	if is_inside_tree():
		$CDAnchor/CoolDown.texture_progress=load(GlobalConst.cd_pictures[int(r)])
	return r
func _pressed() -> void:
	selected=not selected
func _process(delta: float) -> void:
	if is_instance_valid(cd) and unavailable:
		if cd.is_on_floor():
			if sunlight>=data.cost:
				unavailable=false
		elif cd.is_in_cradle():
			cd.add(-delta)
func _ready() -> void:
	reload()
