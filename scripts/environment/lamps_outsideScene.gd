extends Node

@onready var outside_lamp4 = $"../Node3D/SpotLight3D2"
@onready var lampTimer = $"../Node3D/lampTimer"

var lampBlinkInterval1 = 6.0
var lampBlinkInterval2 = 0.1

func blink_lamp():
	
	while true:
		var count = 0
		while count <= 3:
			outside_lamp4.light_energy = 8.887
			lampTimer.start(lampBlinkInterval2)
			await lampTimer.timeout
	
			outside_lamp4.light_energy = 0
			lampTimer.start(lampBlinkInterval2)
			await lampTimer.timeout
			count = count+1
	
		outside_lamp4.light_energy = 8.887
		lampTimer.start(lampBlinkInterval1)
		await lampTimer.timeout
		outside_lamp4.light_energy = 0
		
		lampTimer.start(lampBlinkInterval2)
		await lampTimer.timeout
		outside_lamp4.light_energy = 8.887
		
		lampTimer.start(lampBlinkInterval1)
		await lampTimer.timeout
		outside_lamp4.light_energy = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	blink_lamp()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
