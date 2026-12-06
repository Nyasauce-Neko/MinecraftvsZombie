class_name MapScene
extends Node2D
enum Weather{DAY,NIGHT,SUNNY,CLOUDY,WHITE_NIGHT}
const MUSHROOM_SLEEP:Array[Weather]=[Weather.DAY,Weather.SUNNY,Weather.CLOUDY]
const NO_SUNLIGHT:Array[Weather]=[Weather.CLOUDY,Weather.NIGHT]
const DOUBLE_SUNLIGHT:Array[Weather]=[Weather.SUNNY]
@export var weather:Weather:
	set(v):
		weather=v
		weather_changed.emit()
@export var level:Level
@export var terrain:Array[MapRow]
signal weather_changed(new:Weather)
func set_level() -> void:
	level.height=terrain.size()
	level.length=terrain[0].terrain.size()
func init() -> void:
	pass
