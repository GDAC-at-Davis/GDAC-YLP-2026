@tool

extends DialogueActionable2D

@export var repeatable : bool = false
@export var custom_balloon : PackedScene

var player : CharacterBody2D
var has_run = false

func action() -> void:
	if custom_balloon != null:
		DialogueManager.show_dialogue_balloon_scene(custom_balloon, dialogue_resource, dialogue_cue)
	else:
		super.action()

func _on_body_entered(body: CharacterBody2D) -> void:
	if has_run:
		return
	if not (is_instance_valid(dialogue_resource) and not dialogue_cue.is_empty()):
		return
	if not body.is_in_group("player"):
		return

	player = body
	player.in_dialogue = true
	player.movement_stasis = true
	has_run = true
	
	MelodicGameManager.camera.offset = Vector2(0, 50)
	action()

func _on_actioned() -> void:
	pass

func _on_dialogue_ended(ending_dialogue_resource: DialogueResource) -> void:
	var tween = create_tween()
	tween.tween_property(MelodicGameManager.camera, "offset", Vector2.ZERO, 0.3)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)
	
	if not has_run:
		return
	if ending_dialogue_resource != dialogue_resource:
		return

	if player:
		player.in_dialogue = false
		player.movement_stasis = false
		player = null

	if not repeatable:
		queue_free()
