
extends Node3D

@onready var levelManager = $LevelManager

@onready var cityAmbienceSound = $cityAmbience_sfx
@onready var industrialAmbience = $insideGallery_scene2/industrialAmbience_sfx
@onready var doorMetalEntrance = $doorEntrance_sfx

@onready var player = $Player/player

func swapAudioChannel(channel: String, audio: AudioStreamPlayer) -> void:
	audio.bus = channel

func inicializeLevel():
	levelManager.changeLevel("galleryOutside", "default")
	
	
func transitionLevel(targetLevel: String, entryPoint):
	TransitionScreen.transtion()
	await TransitionScreen.onTransitionFinished
	
	levelManager.changeLevel(targetLevel,entryPoint)
	
func extSceneToInteriorScene() -> void:

	TransitionScreen.transtion()
	#doorMetalEntrance.play()

	await TransitionScreen.onTransitionFinished

	#levelManager.changeLevel("galleryInsideHall1", "fromOutside")

	#cityAmbienceSound.stop()

	#swapAudioChannel("interiorBus", industrialAmbience)
	#swapAudioChannel("interiorBus", player.footstepSound)

	#industrialAmbience.play()

func _ready() -> void:
	inicializeLevel()
