
extends Area3D

# Interaction Metadata
@export_group("Interaction Metadata")

@export var interactType: String = ""
@export var targetLevel: String = ""
@export var entryPoint: String = ""


# Interaction State
var playerNearby: bool = false
var playerReference: Node3D = null


# Called when the node enters the scene tree.
func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


# Quando um corpo entra na área 3D
func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		playerNearby = true
		playerReference = body

		_on_player_entered(body)


# Quando um corpo sai da área 3D
func _on_body_exited(body: Node3D) -> void:
	if body == playerReference:
		playerNearby = false
		playerReference = null

		_on_player_exited(body)


# Quando o player entra na área 3D
func _on_player_entered(player: Node3D) -> void:
	pass


# Quando o player entra na área 3D
func _on_player_exited(player: Node3D) -> void:
	pass


# Returns all interaction metadata.
func getInteractionData() -> Dictionary:
	var interactionData: Dictionary = {
		"interactType": interactType,
		"targetLevel": targetLevel,
		"entryPoint": entryPoint
	}

	return interactionData


# Checks whether the player is inside the interaction area.
func isPlayerNearby() -> bool:
	var nearby: bool = playerNearby

	return nearby
