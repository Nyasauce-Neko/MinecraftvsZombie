class_name GlobalState
static var language:StringName=&"zh_cn"
static var lang_cache:Dictionary[StringName,String]={}
static var user:StringName=&""
static func to_dict() -> Dictionary:
	return {&"language":language,&"user":user}
static func from_dict(d:Dictionary) -> void:
	language=d.get(&"language","zh_cn")
	user=d.get(&"user","")
