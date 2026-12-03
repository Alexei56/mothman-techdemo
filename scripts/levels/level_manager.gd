
extends Node3D

@onready var globalLevel = $".."
@onready var globalEnvironment = $"../globalEnvironment"

@onready var player = $"../Player"
@onready var playerBody = $"../Player/player"

var levels = {
	"galleryOutside": {
		"scene": preload("res://worlds/levels/outsideGallery_level.tscn"),
		"environment": preload("res://worlds/env/outsideGallery_environment.tres"),

		"audio": {
			"ambience": "res://audio/cityAmbience.mp3"
		},

		"entryPoints": {
			"default": "PlayerSpawn",
			"test" : "test2"
		},
	},

	"galleryInsideHall1": {
		"scene": preload("res://worlds/levels/insideGalleryHall1_level.tscn"),
		"environment": preload("res://worlds/env/insideGalleryHall1_environment.tres"),

		"audio": {
			"ambience": "res://audio/industrialAmbience.ogg"
		},

		"entryPoints": {
			"default": "PlayerSpawn",
			"fromOutside": "OutsideEntrance",
			"fromTestRoom": "OutsideEntrance_fromRoomTest",
			"fromTestRoom2": "OutsideEntrance_fromRoomTest2"
		},
		
		
	},
	
	"galleryInsideHall1_testRoom1": {
		"scene": preload("res://debugs/room_test_1.tscn"),
		"environment": preload("res://worlds/env/insideGalleryHall1_environment.tres"),

		"audio": {
			"ambience": "res://audio/industrialAmbience.mp3"
		},

		"entryPoints": {
			"fromInsideGallery": "roomTestEntrance"
		},
		
		
	},
	
	"galleryInsideHall1_testRoom2": {
		"scene": preload("res://debugs/room_test_2.tscn"),
		"environment": preload("res://worlds/env/insideGalleryHall1_environment.tres"),

		"audio": {
			"ambience": "res://audio/industrialAmbience.mp3"
		},

		"entryPoints": {
			"fromInsideGallery": "roomTestEntrance2"
		},
		
		
	}
}



var currentLevel: Node3D

func checkPass(passId: String):
	return passId
	
func changeLevel(levelId: String, entryPoint: String = "default") -> void:
	

	var levelData = levels[levelId]
	var newLevel = levelData["scene"].instantiate()
	
	if currentLevel:
		globalLevel.remove_child(currentLevel)
		currentLevel.queue_free()

	# Adiciona o novo nível
	globalLevel.add_child(newLevel)
	currentLevel = newLevel

	var markerName = levelData["entryPoints"][entryPoint]
	var spawnPoint = newLevel.get_node("EntryPoints/" + markerName)

	playerBody.global_position = spawnPoint.global_position
	playerBody.velocity = Vector3.ZERO

	globalEnvironment.environment = levelData["environment"]
