extends CharacterBody3D

@onready var cam = $Camera3D

@export var speed: float = 10
@export var jump_strength: float = 10

var input: Vector3
var wants_jump: bool

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		self.rotate_object_local(Vector3.UP, 0.01 * event.relative.x * -1);
		cam.rotate_object_local(Vector3.RIGHT, 0.01 * event.relative.y * -1)
	
			
func _process(delta: float):
	input = Vector3(-Input.get_axis("walk_lw", "walk_rw"), 0, Input.get_axis("walk_bw", "walk_fw")) * speed

	if Input.is_action_just_pressed("jump"):
		wants_jump = true

func _physics_process(delta: float):
	self.velocity = Vector3((self.transform.basis * input).x, self.velocity.y, (self.transform.basis * input).z)
	self.velocity.y += get_gravity().y * delta

	if self.is_on_floor():
		if !wants_jump:
			self.velocity.y = 0
		else:
			wants_jump = false
			self.velocity.y = jump_strength

	self.move_and_slide()
	pass
