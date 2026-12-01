
extends Node3D

@onready var cityAmbienceSound = $cityAmbience_sfx
@onready var industrialAmbience = $insideGallery_scene2/industrialAmbience_sfx
@onready var doorMetalEntrance = $doorEntrance_sfx

@onready var player = $Player/player

func swapAudioChannel(channel: String, audio: AudioStreamPlayer) -> void:
	audio.bus = channel


func extSceneToInteriorScene() -> void:

	TransitionScreen.transtion()
	#doorMetalEntrance.play()

	await TransitionScreen.onTransitionFinished

	$LevelManager.changeLevel("galleryInside", "fromOutside")

	#cityAmbienceSound.stop()

	#swapAudioChannel("interiorBus", industrialAmbience)
	#swapAudioChannel("interiorBus", player.footstepSound)

	#industrialAmbience.play()
