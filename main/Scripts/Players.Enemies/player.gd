extends CharacterBody2D
class_name Player


@onready var stamina_component: StaminaComponent = $StaminaComponent
@export var enable_movement: bool = true

func _physics_process(_delta: float) -> void:
	if enable_movement:
		playerMovement(_delta)

func playerMovement(_delta: float) -> void:
	## Read WASD input
	var inputVector = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	velocity = inputVector * 300
	if Input.is_action_just_pressed("interact"):
		self.enable_movement = false
		$Camera2D.enabled = false
		%ArcadeView.process_mode = Node.PROCESS_MODE_ALWAYS
		%ArcadeView/GameCamera.enabled = true
		self.process_mode = Node.PROCESS_MODE_DISABLED
		return

	move_and_slide()
