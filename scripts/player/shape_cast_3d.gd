
extends ShapeCast3D

var InteractType_metaVar = "interactType"

var InteractType_passLevelTarget = "targetLevel"
var InteractType_passLevelEntryPoint = "entryPoint"

var extDoorCollisor = "doorCollisorBody"
var isNearDoor = false
var isNearObject = false

@onready var playerController = $".."



# Called when the node enters the scene tree.
func _ready() -> void:
	pass
	# Replace with function body.


func updateDirection():
	var direction = abs(position.x)

	if playerController.last_dir == "right":
		position.x = direction
	else:
		position.x = -direction


func colliderGetInteractTypeData():
	var data = null
	var target = get_collider(0)

	if target != null:
		if target.has_meta(InteractType_metaVar):
			data = target.get_meta(InteractType_metaVar)

	return data


func colliderGetPassLevelTarget():
	var data
	var target = get_collider(0)
	data = target.get_meta(InteractType_passLevelTarget)
	return data


func colliderGetPassLevelEntryPoint():
	var data
	var target = get_collider(0)
	data = target.get_meta(InteractType_passLevelEntryPoint)
	return data


# Called every physics frame.
func _physics_process(delta: float) -> void:
	updateDirection()

	force_shapecast_update()
	
	#print("Colisões: ", get_collision_count())

	#for i in range(get_collision_count()):
	#	var body = get_collider(i)
	#	print(body.name, " | ", body.get_path())

	isNearDoor = false

	if is_colliding():
		if colliderGetInteractTypeData() == 1:
			isNearDoor = true
