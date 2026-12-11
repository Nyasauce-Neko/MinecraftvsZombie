class_name GlobalFunc
static var node:Node
static func is_enemy(body:Combatant,self_team:GlobalConst.Team) -> bool:
	return is_instance_valid(body) and self_team!=body.team
static func is_friend(body:Combatant,self_team:GlobalConst.Team) -> bool:
	return is_instance_valid(body) and self_team==body.team
static func grid_to_world(grid_pos:Vector2i) -> Vector2:
	return Vector2((grid_pos.x-0.5)*GlobalConst.TILE_SIZE,(grid_pos.y-0.5)*GlobalConst.TILE_SIZE)
static func world_to_grid(world_pos:Vector2) -> Vector2i:
	return Vector2i(floor(world_pos.x/GlobalConst.TILE_SIZE)+1,floor(world_pos.y/GlobalConst.TILE_SIZE)+1)
static func reload_language() -> void:
	var a:Array[bool]=[true,false]
	var j:JSON
	for i in a:
		if GlobalConst.langs.has(GlobalState.language):
			j=load(GlobalConst.langs[GlobalState.language]) as JSON
			if is_instance_valid(j) and j.data!=null and j.data is Dictionary:
				GlobalState.lang_cache=j.data
				break
		if i:
			GlobalState.language=&"zh_cn"
			LogMsg.output(GlobalFunc.translate(&"log.error.global.nonexist_language"),LogMsg.MsgType.ERROR)
		else:
			LogMsg.output(GlobalConst.INVALID_ZH_CN_MSG,LogMsg.MsgType.ERROR)
static func translate(key:StringName,noisy:bool=true) -> String:
	if GlobalState.language==&"":
		return key
	var r:StringName=key
	if GlobalState.lang_cache.has(key):
		r=GlobalState.lang_cache[key]
	elif GlobalState.language!=&"zh_cn":
		var d:Dictionary=GlobalState.lang_cache
		var l:String=GlobalState.language
		if noisy:
			LogMsg.output(GlobalFunc.translate(&"log.error.global.nonexist_key",false),LogMsg.MsgType.ERROR)
		GlobalState.language=&"zh_cn"
		reload_language()
		r=translate(key,noisy)
		GlobalState.lang_cache=d
		GlobalState.language=l
	else:
		if noisy:
			LogMsg.output(GlobalFunc.translate(&"log.error.global.nonexist_key",false),LogMsg.MsgType.ERROR)
			LogMsg.output(GlobalFunc.translate(&"log.error.global.no_key_in_zh_cn",false),LogMsg.MsgType.ERROR)
	return r
static func silk_touch(n:Node,r:Node) -> void:
	for i in n.get_children(true):
		i.scene_file_path=""
		i.owner=r
		silk_touch(i,r)
static func pack(n:Node) -> PackedScene:
	silk_touch(n,n)
	var p:PackedScene=PackedScene.new()
	p.pack(n)
	return p
