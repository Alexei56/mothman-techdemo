
extends Control

@onready var notepadIcon = $notepadIcon
@export var notebook: PackedScene

var notebookOpenSFX
var notebookCloseSFX
var notebookPageFlipSFX

var notebookInstance: Control

var modulateTottalyVisible = 1
var modulateVariableVisible = 0.27

var isOnNotebook = false
var isMouseOverNotepadIcon = false
var isMouseClickedOnNotepadIcon = false


func notebookLoadSFX(notebookGuiReference):
	notebookOpenSFX = notebookGuiReference.get_node("notebookOpen_sfx")
	notebookCloseSFX = notebookGuiReference.get_node("notebookClose_sfx")
	notebookPageFlipSFX = notebookGuiReference.get_node("notebookPageFlip_sfx")


func onNotepadMouseEntered():
	isMouseOverNotepadIcon = true
	changeNotepadIconOpacity()


func onNotepadMouseExited():
	isMouseOverNotepadIcon = false
	changeNotepadIconOpacity()


func disableNotepadIconOnScene():
	notepadIcon.hide()
	notepadIcon.mouse_filter = Control.MOUSE_FILTER_IGNORE


func enableNotepadIconOnScene():
	notepadIcon.show()
	notepadIcon.mouse_filter = Control.MOUSE_FILTER_STOP


func changeNotepadIconOpacity():
	if isMouseOverNotepadIcon:
		notepadIcon.modulate.a = modulateTottalyVisible
	else:
		notepadIcon.modulate.a = modulateVariableVisible


func openNotebook():
	if isOnNotebook:
		return

	isOnNotebook = true
	get_tree().paused = true

	notebookInstance = notebook.instantiate()
	notebookInstance.process_mode = Node.PROCESS_MODE_ALWAYS

	disableNotepadIconOnScene()
	notebookLoadSFX(notebookInstance)

	notebookInstance.tree_exited.connect(onNotebookClosed)

	add_child(notebookInstance)
	notebookOpenSFX.play()


func closeNotebook():
	if isOnNotebook and is_instance_valid(notebookInstance):
		notebookInstance.queue_free()


func onNotebookClosed():
	isOnNotebook = false

	if is_instance_valid(notebookCloseSFX):
		notebookCloseSFX.play()

	get_tree().paused = false
	enableNotepadIconOnScene()

	notebookInstance = null


func _on_texture_rect_gui_input(event: InputEvent):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			openNotebook()


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	notepadIcon.mouse_entered.connect(onNotepadMouseEntered)
	notepadIcon.mouse_exited.connect(onNotepadMouseExited)
	notepadIcon.gui_input.connect(_on_texture_rect_gui_input)


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("book_investigation_page"):
		if isOnNotebook:
			closeNotebook()
		else:
			openNotebook()
