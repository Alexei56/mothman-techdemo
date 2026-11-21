extends Node

@onready var gm_footstep = $"../../../outsideAmbience/GridMap"

@onready var GRASS_BLOCK_name = "block_wildForestGrass"
@onready var DRY_GRASS_BLOCK_name = "block_dryGrass1"
@onready var ROCK_BLOCK_name = "block_rocks1"
@onready var SAND_BLOCK_name = "block_sand1"

const footstep_sounds = {
	"block_wildForestGrass":{
		"walk":preload("res://assets/sounds/footsteps/walk/Footsteps_DirtyGround_Walk_06.wav"),
		"run":preload("res://assets/sounds/footsteps/run/Footsteps_DirtyGround_Run_06.wav"),
	},
	
	"block_rocks1":{
		"walk":preload("res://assets/sounds/footsteps/walk/Footsteps_Rock_Walk_06.wav"),
		"run":preload("res://assets/sounds/footsteps/run/Footsteps_Rock_Run_06.wav"),
	},
		
	"block_sand1":{
		"walk":preload("res://assets/sounds/footsteps/walk/Footsteps_Sand_Walk_19.wav"),
		"run":preload("res://assets/sounds/footsteps/run/Footsteps_Sand_Run_19.wav")
		
	},
		
}

func get_sound_footstep_type(position, isPlayerRunning):
	var audiostream_preload = null
	var block_name = gm_footstep.get_cell_name(position)
	var movement = "run" if isPlayerRunning else "walk"
	
	if footstep_sounds.has(block_name):
		if footstep_sounds[block_name].has(movement):
				audiostream_preload = footstep_sounds[block_name][movement]
		
	return audiostream_preload
