class_name LogMsg
enum MsgType{DEBUG,INFO,WARNING,ERROR,FATAL}
const TYPE_HEAD:Array[String]=["D","I","W","E","F"]
static func output(msg:String,type:MsgType) -> String:
	var head:String=TYPE_HEAD[type]
	var r:String="[{head}]{msg}".format({"head":head,"msg":msg})
	print(r)
	return r
