
extends RayCast3D

var InteractType_metaVar = "interactType"

var InteractType_passLevelTarget = "targetLevel"
var InteractType_passLevelEntryPoint = "entryPoint"

var extDoorCollisor = "doorCollisorBody"
var isNearDoor = false
var isNearObject = false

@onready var playerController = get_parent()
var rayDistance = abs(target_position.x)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Target Position: ", target_position)
	print("Ray Distance: ", rayDistance)
	print("Last Direction: ", playerController.last_dir)
	# Replace with function body.

func updateDirection():
	if playerController.last_dir == "right":
		rotation_degrees.y = 0
	else:
		rotation_degrees.y = 180

func colliderGetInteractTypeData():
	var data
	var target = get_collider()
	data = target.get_meta(InteractType_metaVar)
	return data
	
func colliderGetPassLevelTarget():
	var data
	var target = get_collider()
	data = target.get_meta(InteractType_passLevelTarget)
	return data
	
func colliderGetPassLevelEntryPoint():
	var data
	var target = get_collider()
	data = target.get_meta(InteractType_passLevelEntryPoint)
	return data
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	updateDirection()

	isNearDoor = false
	if is_colliding():
		if colliderGetInteractTypeData() == 1:
			isNearDoor = true
