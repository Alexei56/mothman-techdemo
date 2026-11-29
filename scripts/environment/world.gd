extends Node3D

@onready var cityAmbienceSound = $cityAmbience_sfx
@onready var industrialAmbience = $insideGallery_scene2/industrialAmbience_sfx
@onready var doorMetalEntrance = $doorEntrance_sfx
@onready var dippingWater = $insideGallery_scene2/dippingSound_sfx
# Called when the node enters the scene tree for the first time.

@onready var player = $Player/player
@onready var global_env = $globalEnvironment
@onready var targetPosition = $insideGallery_scene2/initScene

var ext_env = preload("res://worlds/exteriorEnvironment.tres")
var int_env = preload("res://worlds/interiorEnvironment.tres")

var ext_scene = preload("res://worlds/outside_ambience.tscn")
var int_scene = preload("res://worlds/inside_gallery_scene_3.tscn")

func swapAmbience(global_env, preload_env):
	global_env.environment = preload_env
	
func swapAudioChannel(channel: String, audio):
	audio.bus = channel
	
func newPlayerPos(player, targetPosition):
	player.global_position = targetPosition.global_position
	
func sceneTransition(actualScene, nextScene):
	var parent = actualScene.get_parent()
	var newScene = nextScene.instantiate()
	
	parent.add_child(newScene)
	actualScene.queue_free()
	
func extSceneToInteriorScene():
	
	TransitionScreen.transtion()
	doorMetalEntrance.play()
	await TransitionScreen.onTransitionFinished
	sceneTransition($outsideAmbience, int_scene)
	newPlayerPos(player, targetPosition)
	swapAmbience(global_env, int_env)
	cityAmbienceSound.stop()
	
	swapAudioChannel("interiorBus", industrialAmbience)
	swapAudioChannel("interiorBus", dippingWater )
	swapAudioChannel("interiorBus", player.footstepSound )
	industrialAmbience.play()
	dippingWater.play()
	
	
func _ready() -> void:
	swapAmbience(global_env, ext_env)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
