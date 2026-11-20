extends Node

var footstep_manager: FootstepManager
var footstep_sound

func play_footstepSound(playerPosition, isPlayerRunning):
	footstep_sound = footstep_manager.get_sound_footstep_type(playerPosition, isPlayerRunning)
	
