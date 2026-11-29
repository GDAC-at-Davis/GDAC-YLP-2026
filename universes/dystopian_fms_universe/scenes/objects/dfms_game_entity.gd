extends CharacterBody2D
class_name DFMSGameEntity


@export var pauses_in_selection_mode: bool = true


func _ready():
	dfmsGameManager.selection_paused.connect(_on_selection_paused)
	dfmsGameManager.selection_unpaused.connect(_on_selection_unpaused)


func _on_selection_paused():
	if pauses_in_selection_mode:
		set_physics_process(false)


func _on_selection_unpaused():
	if pauses_in_selection_mode:
		set_physics_process(true)
