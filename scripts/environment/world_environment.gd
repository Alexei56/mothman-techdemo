extends WorldEnvironment

@export var sun: DirectionalLight3D
@export var rotationSunSpeed : float

@export var min_sun_energy : float
@export var max_sun_energy : float

func dayNightSystem(delta: float) -> void:
	rotateSunMoon(delta)
	sunFading(delta)
func rotateSunMoon(delta: float) -> void:
	sun.rotate_x(deg_to_rad(rotationSunSpeed*delta))
func sunFading(delta: float) -> void:
	
	var sun_height := sun.global_transform.basis.z.y
	
	if sun_height < 0.0:
		sun.light_energy = lerp(sun.light_energy, min_sun_energy, delta * 2.0)
	else:
		sun.light_energy = lerp(sun.light_energy, max_sun_energy, delta * 2.0)

func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	dayNightSystem(delta)
