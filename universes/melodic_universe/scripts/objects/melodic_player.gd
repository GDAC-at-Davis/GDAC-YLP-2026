extends CharacterBody2D

var speed = 300.0
var jump_speed = -400.0
var movement_stasis : bool = false
var in_dialogue : bool = false
var is_singing : bool = false

@onready var sfx = $Sfx

@onready var sprite = $Sprite2D
@onready var anim_player = $AnimationPlayer

func _ready() -> void:
	anim_player.animation_finished.connect(_on_animation_finished)

func _physics_process(delta):
	# Add the gravity.
	velocity += get_gravity() * delta
	
	if not movement_stasis:
		# Handle Jump.
		if Input.is_action_just_pressed("up") and is_on_floor():
			velocity.y = jump_speed

		# Get the input direction.
		var direction = Input.get_axis("left", "right")
		velocity.x = direction * speed
		
		if not is_singing:
			if velocity.x != 0:
				if not is_on_floor():
					anim_player.stop()
				else:
					anim_player.play("walk")
			else:
				anim_player.play("RESET")
		
		if direction != 0:
			var facing_right = direction > 0
			sprite.flip_h = !facing_right
	else:
		velocity.x = 0
		
	move_and_slide()
	
	# Beat sync
	if Input.is_action_just_pressed("melodic-beat"):
		print("Pressed E")
		# MelodicGameManager.metronome.print_on_beat()
		if not (MelodicGameManager.darkness == null):
			if (MelodicGameManager.darkness.can_fade_out):
				start_sing()
				sfx.play()
				MelodicGameManager.darkness.fade_out()
		else:
			start_sing()
			sfx.play()

	# Debug: Detecting button inputs 
	# custom_1: shift, space
	# custom_2: q
	# custom_3: e
	#var inputs = ["a", "b", "c", "custom_1", "custom_2", "custom_3"]
	#for i in inputs:
		#if Input.is_action_just_pressed(i):
			#print(i)
func start_sing():
	is_singing = true
	anim_player.play("sing")
	
func _on_animation_finished(anim_name):
	if anim_name == "sing":
		is_singing = false
