class_name GlobalConst
const INVALID_ZH_CN_MSG:String="呜呜，Nyasauce失忆了，连中文都想不起来了"
const TILE_SIZE:int=128
enum Team{FRIEND,ENEMY}
enum CardRarity{NULL,GREEN,PURPLE,GRAY,BLUE}
enum Terrain{DENY,GRASS,WATER,ALLOW}
enum TerrainLimit{NONE,GRASS,WATER,PURPLE}
enum Type{PLANT,ZOMBIE,BULLET,SUPPLY}
enum PlantType{NONE,OCCUPY,SUPPORT,PROTECT,HOVERING}
const BOUNDARY:String="res://objects/others/boundary.tscn"
const DEFEAT_LINE:String="res://objects/others/lines/defeat_line.tscn"
const RED_LINE:String="res://objects/others/lines/red_line.tscn"
const PLACE_CHECKER:String="res://objects/others/place_checker.tscn"
const SUN:String="res://objects/others/sun.tscn"
const combatant_modulate_modifiers:Dictionary[StringName,String]={
	&"hypnotize":"res://assets/resources/combatant/hypnotize.tres",
	&"slowness":"res://assets/resources/combatant/slowness.tres"
}
const guis:Dictionary[StringName,String]={
	&"welcome":"res://objects/gui/welcome.tscn",
	&"main":"res://objects/gui/main_menu.tscn",
	&"more":"res://objects/gui/more.tscn"
}
const generators:Dictionary[StringName,String]={
	&"mvz:empty":"res://objects/levelset/generator/empty.tscn",
	&"mvz:wave":"res://objects/levelset/generator/wave.tscn"
}
const card_rarity_pictures:Array[String]=[
	"",
	"res://assets/textures/slots/cards/green.png",
	"res://assets/textures/slots/cards/purple.png",
	"res://assets/textures/slots/cards/gray.png",
	"res://assets/textures/slots/cards/blue.png"
]
const card_rarity_titles:Array[String]=[
	"",
	"res://assets/textures/slots/titles/green.png",
	"res://assets/textures/slots/titles/purple.png",
	"res://assets/textures/slots/titles/gray.png",
	"res://assets/textures/slots/titles/blue.png"
]
const item_provider:Array[String]=[
	"res://objects/slot/slot_base.tscn",
	"res://objects/slot/slot_base.tscn"
]
const map_scenes:Dictionary[StringName,String]={
	&"mvz:grassland_day":"res://objects/levelset/scene/grassland_day.tscn"
}
const plant_scenes:Dictionary[StringName,String]={
	&"mvz:peashooter":"res://objects/plant/peashooter.tscn",
	&"mvz:sunflower":"res://objects/plant/sunflower.tscn",
	&"mvz:cherry_bomb":"res://objects/plant/cherry_bomb.tscn",
	&"mvz:wallnut":"res://objects/plant/wallnut.tscn",
	&"mvz:potato_mine":"res://objects/plant/potato_mine.tscn",
	&"mvz:snow_peashooter":"res://objects/plant/snow_peashooter.tscn",
	&"mvz:chomper":"res://objects/plant/chomper.tscn",
	&"mvz:repeater":"res://objects/plant/repeater.tscn",
	&"mvz:puff_shroom":"res://objects/plant/puff_shroom.tscn",
	&"mvz:moonlight_shroom":"res://objects/plant/moonlight_shroom.tscn"
}
const zombie_scenes:Dictionary[StringName,String]={
	&"mvz:ordinary":"res://objects/zombie/ordinary.tscn",
	&"mvz:conehead":"res://objects/zombie/conehead.tscn",
	&"mvz:buckethead":"res://objects/zombie/buckethead.tscn",
	&"mvz:doorholder":"res://objects/zombie/doorholder.tscn"
}
const bullet_scenes:Dictionary[StringName,String]={
	&"mvz:pea":"res://objects/projectile/pea.tscn",
	&"mvz:snow_pea":"res://objects/projectile/snow_pea.tscn",
	&"mvz:ice_bomb":"res://objects/projectile/ice_bomb.tscn",
	&"mvz:puff":"res://objects/projectile/puff.tscn",
	&"mvz:fire_pea0":"res://objects/projectile/fire_pea0.tscn"
}
const supply_scenes:Dictionary[StringName,String]={
	&"mvz:sunlight":"res://objects/supply/sunlight.tscn"
}
const effect_scenes:Dictionary[StringName,String]={
	&"mvz:slowness":"res://objects/effect/slowness.tscn",
	&"mvz:freeze":"res://objects/effect/freeze.tscn"
}
const helmet_scenes:Dictionary[StringName,String]={
	&"mvz:cone":"res://objects/helmet/cone.tscn",
	&"mvz:bucket":"res://objects/helmet/bucket.tscn"
}
const shield_scenes:Dictionary[StringName,String]={
	&"mvz:iron_door":"res://objects/shield/iron_door.tscn"
}
const effects:Dictionary[StringName,String]={
	&"mvz:slowness":"res://objects/effect/slowness.tscn",
	&"mvz:freeze":"res://objects/effect/freeze.tscn"
}
const pictures:Dictionary[StringName,String]={
	&"mvz:peashooter":"res://assets/textures/plants/peashooter/0.png",
	&"mvz:sunflower":"res://assets/textures/plants/sunflower.png",
	&"mvz:cherry_bomb":"res://assets/textures/plants/cherry_bomb/0.png",
	&"mvz:wallnut":"res://assets/textures/plants/wallnut/0.png",
	&"mvz:potato_mine":"res://assets/textures/plants/potato_mine/1.png",
	&"mvz:snow_peashooter":"res://assets/textures/plants/snow_peashooter/0.png",
	&"mvz:chomper":"res://assets/textures/plants/chomper/resting.png",
	&"mvz:repeater":"res://assets/textures/plants/repeater/0.png",
	&"mvz:puff_shroom":"res://assets/textures/plants/puff_shroom.png",
	&"mvz:moonlight_shroom":"res://assets/textures/plants/moonlight_shroom/0.png",
	&"mvz:ordinary":"res://assets/textures/zombies/ordinary/0.png",
	&"mvz:conehead":"res://assets/textures/zombies/conehead.png",
	&"mvz:buckethead":"res://assets/textures/zombies/buckethead.png",
	&"mvz:doorholder":"res://assets/textures/zombies/doorholder.png",
	&"mvz:sunlight":"res://assets/textures/supplies/sunlight.png"
}
const cd_pictures:Array[String]=[
	"res://assets/textures/slots/cooldown/need_sunlight.png",
	"res://assets/textures/slots/cooldown/cool_down.png"
]
const wave_generator_backgrounds:Dictionary[StringName,String]={
	&"normal":"res://assets/textures/levelset/generator/wave/background/normal.png",
	&"hard_a":"res://assets/textures/levelset/generator/wave/background/hard_a.png",
	&"hard_b":"res://assets/textures/levelset/generator/wave/background/hard_b.png",
	&"hard_b_extra":"res://assets/textures/levelset/generator/wave/background/hard_b_extra.png"
}
const wave_generator_progresses:Dictionary[StringName,String]={
	&"normal":"res://assets/textures/levelset/generator/wave/progress/normal.png",
	&"hard_a":"res://assets/textures/levelset/generator/wave/progress/hard_a.png",
	&"hard_b":"res://assets/textures/levelset/generator/wave/progress/hard_b.png",
	&"hard_b_extra":"res://assets/textures/levelset/generator/wave/progress/hard_b_extra.png"
}
const wave_generator_label_settings:Dictionary[StringName,String]={
	&"normal":"res://assets/resources/levelset/generator/wave/labels/wave/normal.tres",
	&"hard_a":"res://assets/resources/levelset/generator/wave/labels/wave/hard_a.tres",
	&"hard_b":"res://assets/resources/levelset/generator/wave/labels/wave/hard_b.tres",
	&"hard_b_extra":"res://assets/resources/levelset/generator/wave/labels/wave/hard_b_extra.tres"
}
const card_data:Dictionary[StringName,String]={
	&"mvz:empty":"res://assets/resources/card_data/empty.tres",
	&"mvz:peashooter":"res://assets/resources/card_data/peashooter.tres",
	&"mvz:sunflower":"res://assets/resources/card_data/sunflower.tres",
	&"mvz:cherry_bomb":"res://assets/resources/card_data/cherry_bomb.tres",
	&"mvz:wallnut":"res://assets/resources/card_data/wallnut.tres",
	&"mvz:potato_mine":"res://assets/resources/card_data/potato_mine.tres",
	&"mvz:snow_peashooter":"res://assets/resources/card_data/snow_peashooter.tres",
	&"mvz:chomper":"res://assets/resources/card_data/chomper.tres",
	&"mvz:repeater":"res://assets/resources/card_data/repeater.tres",
	&"mvz:puff_shroom":"res://assets/resources/card_data/puff_shroom.tres",
	&"mvz:moonlight_shroom":"res://assets/resources/card_data/moonlight_shroom.tres",
	&"mvz:ordinary":"res://assets/resources/card_data/ordinary.tres",
	&"mvz:conehead":"res://assets/resources/card_data/conehead.tres",
	&"mvz:buckethead":"res://assets/resources/card_data/buckethead.tres",
	&"mvz:doorholder":"res://assets/resources/card_data/doorholder.tres"
}
const langs:Dictionary[StringName,String]={
	&"en_us":"res://assets/texts/en_us.json",
	&"zh_cn":"res://assets/texts/zh_cn.json"
}
"""
const terrain_set:Dictionary={
	"mvz:grassland":[
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS]
	],
	"mvz:classic_pool":[
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS],
		[Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER],
		[Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS]
	],
	"mvz:square_pool":[
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.GRASS,Terrain.GRASS],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.GRASS,Terrain.GRASS],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.GRASS,Terrain.GRASS],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.GRASS,Terrain.GRASS],
		[Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS,Terrain.GRASS]
	],
	"mvz:big_pool":[
		[Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER],
		[Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER],
		[Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER],
		[Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER],
		[Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER],
		[Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER,Terrain.WATER]
	],
	"mvz:laboratory":[
		[Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY],
		[Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW],
		[Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW],
		[Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW,Terrain.ALLOW],
		[Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY,Terrain.DENY]
	]
}
var terrain_modifier:Dictionary={
	"mvz:grassland":[Modifier.init(0.0),Modifier.init(0.0),Modifier.init(0.0),Modifier.init(0.0),Modifier.init(0.0)],
	"mvz:classic_pool":[Modifier.init(0.0),Modifier.init(0.0),AddModifier.init(25.0),AddModifier.init(25.0),Modifier.init(0.0),Modifier.init(0.0)],
	"mvz:square_pool":[Modifier.init(0.0),Modifier.init(25.0),AddModifier.init(25.0),AddModifier.init(25.0),Modifier.init(25.0),Modifier.init(0.0)],
	"mvz:big_pool":[AddModifier.init(25.0),AddModifier.init(25.0),AddModifier.init(25.0),AddModifier.init(25.0),AddModifier.init(25.0),AddModifier.init(25.0)],
	"mvz:laboratory":[MultiModifier.init(2.0),Modifier.init(0.0),Modifier.init(0.0),Modifier.init(0.0),MultiModifier.init(2.0)]
} 
"""
