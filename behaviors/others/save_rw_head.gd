#class_name SaveRWHead
extends Node
var root:String=OS.get_executable_path().get_base_dir().path_join("saves")
func _ready() -> void:
	if not DirAccess.dir_exists_absolute(root):
		var e:Error=DirAccess.make_dir_recursive_absolute(root)
		if e:
			OS.alert(LogMsg.output(GlobalFunc.translate("log.fatal.save.unwriteable"),LogMsg.MsgType.FATAL))
			get_tree().quit(-1)
func save_global_state() -> FileAccess:
	_ready()
	var f:FileAccess=FileAccess.open(root.path_join("global.tres"),FileAccess.WRITE)
	f.store_var(GlobalState.to_dict())
	f.close()
	return f
func load_global_state() -> FileAccess:
	var p:String=root.path_join("global.dat")
	if FileAccess.file_exists(p):
		var f:FileAccess=FileAccess.open(p,FileAccess.READ)
		var d:Dictionary=f.get_var()
		GlobalState.from_dict(d)
		return f
	else:
		return null
func silk_touch(n:Node,r:Node) -> void:
	for i in n.get_children(true):
		i.scene_file_path=""
		i.owner=r
		silk_touch(i,r)
func pack(n:Node) -> PackedScene:
	silk_touch(n,n)
	var p:PackedScene=PackedScene.new()
	p.pack(n)
	return p
