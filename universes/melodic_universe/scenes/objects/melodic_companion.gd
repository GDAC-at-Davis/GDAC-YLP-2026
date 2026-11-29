extends CharacterBody2D

@export var target: Node2D
@export var follow_speed: float = 5.0
@export var offset: Vector2 = Vector2(-30, 0)

@onready var anim_player = $AnimationPlayer

func _physics_process(_delta: float) -> void:
	if not target:
		return
	
	if target.velocity.x < 0:
		offset = Vector2(30, 0)
		$Sprite2D.flip_h = true
	elif target.velocity.x > 0:
		offset = Vector2(-30, 0)
		$Sprite2D.flip_h = false
	var target_pos = target.global_position + offset
	# Multiplying the distance vector by follow_speed creates smooth deceleration
	velocity = (target_pos - global_position) * follow_speed
	move_and_slide()
	
	if round(velocity.x) != 0 and round(velocity.y) == 0:
		anim_player.play("walk")
	else:
		if not is_on_floor():
			anim_player.stop()
		else:
			anim_player.play("RESET")
		
	
