extends RayCast3D

var InteractType_metaVar = "interactType"

var InteractType_passLevelTarget = "targetLevel"
var InteractType_passLevelEntryPoint = "entryPoint"

var extDoorCollisor = "doorCollisorBody"
var isNearExtDoor = false
var isNearObject = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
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
	isNearExtDoor = false
	if is_colliding():
		if get_collider().name == extDoorCollisor:
			isNearExtDoor = true
	
