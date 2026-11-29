extends RayCast3D

var extDoorCollisor = "doorCollisorBody"
var isNearExtDoor = false
var isNearObject = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	isNearExtDoor = false
	if is_colliding():
		if get_collider().name == extDoorCollisor:
			isNearExtDoor = true
	
