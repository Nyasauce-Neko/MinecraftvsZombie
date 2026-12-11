class_name ShuffleBag
extends Resource
@export var lucky_pool:Array[ItemChance]
@export var bag:PackedFloat32Array=[]
var rng:RandomNumberGenerator=RandomNumberGenerator.new()
static func init(p:Array[ItemChance]) -> ShuffleBag:
	var r:ShuffleBag=ShuffleBag.new()
	r.lucky_pool=p
	return r
func _init() -> void:
	bag=[]
	for i in lucky_pool:
		bag.append(float(i.chance))
func empty_check() -> void:
	var b:bool=true
	for i in bag:
		if i<0:
			break
		if i>0:
			b=false
			break
	if b:
		_init()
func throw_the_dice() -> int:
	empty_check()
	var r:int=rng.rand_weighted(bag)
	bag[r]-=1.0
	return r
func draw_the_lots() -> String:
	return lucky_pool[throw_the_dice()].item
