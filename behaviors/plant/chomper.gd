class_name Chomper
extends Attacker
func init() -> void:
	super.init()
	self.id=&"mvz:chomper"
	self.cd=NumContained.init_from0(30)
	self.cd_after=NumContained.init_base(1.0)
	self.cd_before=NumContained.init_base(1.0)
	self.plant_type=GlobalConst.PlantType.OCCUPY
func ready() -> void:
	$RayCast2D.collision_mask=Height.NORMAL
	$Teeth.collision_mask=Height.NORMAL
	super.ready()
func _init() -> void:
	super._init()
	if is_instance_valid(cd):
		cd.on_floor.connect(swallow)
func detect() -> bool:
	var b:bool
	b=super.detect() and ray_detecting($RayCast2D,false)
	if b:
		if is_inside_tree():
			if not $Sprite2D.is_playing():
				$Sprite2D.play(&"open")
			var v:Vector2=Vector2(0.0,0.0)
			var c:int=0
			for i in ray_targets[$RayCast2D as RayCast2D].targets:
				v+=i.position
				c+=1
			if c!=0:
				v/=c
				v-=position
				$Teeth.position=v
				area_detecting($Teeth,true)
	else:
		if is_inside_tree():
			if $Sprite2D.is_playing():
				$Sprite2D.stop()
	return b
func skill() -> void:
	for i in area_targets[$Teeth as Area2D].targets:
		i.die(false)
	$Sprite2D.play(&"close")
func swallow() -> void:
	if is_inside_tree():
		$Sprite2D.animation=&"open"
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	$Teeth.position+=Vector2(0,0)
