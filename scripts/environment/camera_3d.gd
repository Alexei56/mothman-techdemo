extends Camera3D

var targetRotation = 1.2


#Faz a rotação usando interpolação linear entre a rotação atual e 1.2 graus e -1.2 graus no eixo Z
#Faz a câmera ter sensação de rotacionar levemente
func lerpCameraRotation(delta):
		rotation.z = lerp_angle(rotation.z, deg_to_rad(targetRotation), 0.2 * delta)
		
		if absf(angle_difference(rotation.z, deg_to_rad(targetRotation))) < 0.01:
			targetRotation *= -1

func _ready() -> void:
	pass
	 # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	lerpCameraRotation(delta)
