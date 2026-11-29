extends CharacterBody2D


const SPEED = 50.0

@onready var player = get_node("../dfms_player")

var facing = Vector2.RIGHT
var chasing = false
var detecting = false

func check_mask() -> bool:
	#debug
	print(player.MaskOn)
	#return func
	return not player.MaskOn
	
#Enemy movement
func _physics_process(delta: float) -> void:
	#direction = where player is relative to the enemy
	#detect = where the enemy is facing
	var direction = (player.global_position - global_position).normalized()
	var detected  = facing.dot(direction) > 0 
	
	
	#Changes the guards facing direction
	if velocity.x > 0:
		facing = Vector2.RIGHT
		$Sprite2D.flip_h
	elif velocity.x < 0:
		facing = Vector2.LEFT
		$Sprite2D.flip_h
		
	#moves the enemy towards the player if
	#1. they don't have a mask on
	#2. they are in front of the enemy
	if check_mask() and detected:
		#waits 3 seconds before going towards the player
		if not detecting and not chasing:
			detecting = true
			await get_tree().create_timer(3.0).timeout
			detecting = false
			#rechecks for a mask after the 3 second pause
			if check_mask() and detected:
				chasing = true
	if chasing:
		if player.MaskOn == false and detected:
			velocity = direction * SPEED
		else:
			chasing = false
			velocity = Vector2.ZERO
	else:
		velocity = Vector2.ZERO
	move_and_slide()
	
#checks if player has mask
#if mask true returns false
#if mask false returns true 

#debug
