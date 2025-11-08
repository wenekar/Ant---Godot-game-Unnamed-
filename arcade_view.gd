extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		%player.enable_movement = true
		$GameCamera.enabled = false
		%player/Camera2D.enabled = true
		%player.process_mode = Node.PROCESS_MODE_ALWAYS
		self.process_mode = Node.PROCESS_MODE_DISABLED
		return
