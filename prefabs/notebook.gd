extends Control

var isOnPage0 : bool = false
var isOnPage1 : bool = true
var isOnPage2 : bool = false


@onready var page0 : Control = $page0
@onready var page1 : Control = $page1
@onready var page2 : Control = $page2

@onready var notesPage : Control = $page0
@onready var investigationPage : Control = $page1
@onready var configPage : Control = $page2

@onready var closeBookButton : Button = $closeNotebook

var isOnNotebook 
# Called when the node enters the scene tree for the first time.

func closeNotebook():
	isOnNotebook = false
	queue_free()

func onCloseNotebookPressed():
	closeNotebook()
	
func _ready() -> void:
	closeBookButton.pressed.connect(onCloseNotebookPressed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
