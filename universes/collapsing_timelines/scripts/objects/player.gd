extends PossessableCharacter

var speed = 200.0
var jump_speed = -400.0

func _ready() -> void:
	super._ready()
	$AnimatedSprite2D.play("idle_front")

func _physics_process(delta):
	# Add the gravity.
	velocity += get_gravity() * delta

	move_and_slide()
	
func handle_jump(force: bool = false) -> void:
	if (!_is_possessed && !force): return
	# Handle Jump.
	if (!is_on_floor()):
		return
	velocity.y = jump_speed

func handle_movement(horizontal_input: float, force: bool = false) -> void:
	if (!_is_possessed && !force): return
	
	# Get the input direction.
	velocity.x = horizontal_input * speed
	
	var anim_clip: StringName = "idle_front"
	if abs(velocity.x) > 0:
		anim_clip = "walking_left" if velocity.x < 0 else "walking_right"
	
	$AnimatedSprite2D.play(anim_clip)
