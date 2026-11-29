extends CanvasLayer

signal onTransitionFinished

@onready var colorRect = $ColorRect
@onready var animationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	colorRect.visible = false
	animationPlayer.animation_finished.connect(onAnimationFinished)


func onAnimationFinished(animName):
	if animName == "fadeToBlack":
		onTransitionFinished.emit()
		animationPlayer.play("fadeToNormal")
	elif animName == "fadeToNormal":
		colorRect.visible = false
		
func transtion():
	colorRect.visible = true
	animationPlayer.play("fadeToBlack")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
