extends GridMap

@onready var gm := $"."

func get_cell_name(position: Vector3):
	var item_id = gm.get_cell_item(position)
	var block_name = gm.mesh_library.get_item_name(item_id)
	return block_name
		
