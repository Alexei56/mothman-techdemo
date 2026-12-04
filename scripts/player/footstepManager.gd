
extends Node

# @onready var gmFootstep = get_parent().get_node("GridMap")
@onready var shapeCast = $"../ShapeCast3D"

@onready var GRASS_BLOCK_name = "block_wildForestGrass"
@onready var DRY_GRASS_BLOCK_name = "block_dryGrass1"
@onready var ROCK_BLOCK_name = "block_rocks1"
@onready var SAND_BLOCK_name = "block_sand1"


const footstepSounds = {
	"block_wildForestGrass": {
		"walk": preload("res://assets/sounds/footsteps/walk/Footsteps_DirtyGround_Walk_06.wav"),
		"run": preload("res://assets/sounds/footsteps/run/Footsteps_DirtyGround_Run_06.wav"),
	},

	"block_rocks1": {
		"walk": preload("res://assets/sounds/footsteps/walk/Footsteps_Rock_Walk_06.wav"),
		"run": preload("res://assets/sounds/footsteps/run/Footsteps_Rock_Run_06.wav"),
	},

	"block_sand1": {
		"walk": preload("res://assets/sounds/footsteps/walk/Footsteps_Sand_Walk_19.wav"),
		"run": preload("res://assets/sounds/footsteps/run/Footsteps_Sand_Run_19.wav")
	},

	"CeramicWhite": {
		"walk": preload("res://assets/sounds/footsteps/walk/Footsteps_Rock_Walk_06.wav"),
		"run": preload("res://assets/sounds/footsteps/run/Footsteps_Rock_Run_06.wav"),
	},
}


func get_sound_footstep_type(position: Vector3, isPlayerRunning: bool):

	var movement = "run" if isPlayerRunning else "walk"
	var footstepSound = null

	# if is_instance_valid(gmFootstep):
	#     var blockName = gmFootstep.get_cell_name(position)
	#     if footstepSounds.has(blockName):
	#         footstepSound = footstepSounds[blockName][movement]

	if shapeCast.is_colliding():

		var collider = shapeCast.get_collider(0)

		if collider is MeshInstance3D:

			var material = collider.get_active_material(0)

			if material != null:
				footstepSound = footstepSounds.get(material.resource_name, {}).get(movement)

	return footstepSound
