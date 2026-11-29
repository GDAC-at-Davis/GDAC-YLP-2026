extends Camera2D

@export var follow_speed: float = 4.0
@export var zoom_speed: float = 12.0

# This should be the World node
var world: Node

func _ready() -> void:
	world = get_parent()

func _physics_process(delta: float) -> void:
	if world.buddy:
		global_position = lerp(global_position, world.buddy.global_position, follow_speed * delta)
		zoom = lerp(zoom, world.buddy.zoom, zoom_speed * delta)
