extends CharacterBody2D
class_name DFMSGameEntity


@export_group("Active States")
@export var active_in_player_active_mode: bool = true
@export var active_in_selection_mode: bool = false
@export var active_in_dialogue_mode: bool = false


func _ready():
	dfmsGameManager.enter_player_active_mode.connect(_on_enter_player_active_mode)
	dfmsGameManager.enter_selection_mode.connect(_on_enter_selection_mode)
	dfmsGameManager.enter_dialogue_mode.connect(_on_enter_dialogue_mode)


func _on_enter_player_active_mode():
	set_physics_process(active_in_player_active_mode)
	set_process_unhandled_input(active_in_player_active_mode)


func _on_enter_selection_mode(_pos):
	set_physics_process(active_in_selection_mode)
	set_process_unhandled_input(active_in_selection_mode)


func _on_enter_dialogue_mode():
	set_physics_process(active_in_dialogue_mode)
	set_process_unhandled_input(active_in_dialogue_mode)
