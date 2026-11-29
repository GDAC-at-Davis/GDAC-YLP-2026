extends StaticBody2D
class_name DFMSInteractableObject

@export_group("Dependencies")
@export var collision_box: CollisionShape2D
@export var sprite: Sprite2D
@export var interact_zone: DFMSInteractableZone
@export_group("")
@export var is_currently_active: bool = true:
	set(new_value):
		is_currently_active = new_value
		material.set_shader_parameter("is_glowing", new_value)
	get:
		return is_currently_active
@export var has_collision: bool = false:
	set(new_collision):
		collision_box.disabled = not new_collision
		has_collision = new_collision
	get:
		return has_collision
@export var hover_color: Color = Color.AQUA
@export var glow_color: Color = Color.WHITE


func _ready():
	material.set_shader_parameter("glow_color", glow_color)
	dfmsGameManager.enter_selection_mode.connect(_on_enter_selection_mode)
	dfmsGameManager.exit_selection_mode.connect(_on_exit_selection_mode)
	interact_zone.hovered.connect(_on_hovered)
	interact_zone.dehovered.connect(_on_dehovered)


func _on_enter_selection_mode(_pos):
	is_currently_active = true


func _on_exit_selection_mode():
	is_currently_active = false
	_on_dehovered()


func _on_hovered():
	material.set_shader_parameter("glow_color", hover_color)
	material.set_shader_parameter("is_wavering", false)


func _on_dehovered():
	material.set_shader_parameter("glow_color", glow_color)
	material.set_shader_parameter("is_wavering", true)
