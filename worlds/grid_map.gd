extends GridMap

@onready var gm := $"."

func get_cell_name(position: Vector3):
	var block_name = ""
	var item_id = gm.get_cell_item(position)
	if item_id != -1:
		block_name = gm.mesh_library.get_item_name(item_id)
	return block_name
		
