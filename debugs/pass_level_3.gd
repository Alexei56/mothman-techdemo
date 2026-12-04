extends StaticBody3D

func _ready():
	print("READY: ", name)
	print("Layer: ", collision_layer)
	print("Global: ", global_transform)
