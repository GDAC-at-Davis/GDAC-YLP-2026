extends State

@export var idle_state: State
@export var player: CharacterBody2D

func enter_state() -> void:
	# Change to movement sprite
	pass

func exit_state() -> void:
	pass

func update(_delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	# Move player in the direction of the input multiplied by their movement speed
	var direction = Input.get_vector("left", "right", "up", "down")
	if direction != Vector2.ZERO:
		player.velocity.x = move_toward(player.velocity.x, direction.x * player.move_speed, player.fly_acceleration * delta)
		player.velocity.y = move_toward(player.velocity.y, direction.y * player.move_speed, player.fly_acceleration * delta)
	else:
		# When no directions are inputted anymore, change to idle state
		switch_state.emit(idle_state)
