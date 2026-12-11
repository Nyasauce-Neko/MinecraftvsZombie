class_name Indicator
extends Card
func _on_sunlight_changed(new:int):
	$CardBase/Count.text=str(new)
func _init() -> void:
	id=""
func _pressed() -> void:
	selected=true
	selected=false
func _ready() -> void:
	pass
