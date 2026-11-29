extends Sprite2D

@export var swap_trigger: Interactable
@export var normal_tex: Texture2D
@export var swapped_tex: Texture2D

var has_swapped: bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	swap_trigger.on_interacted.connect(on_interacted)
	texture = normal_tex

func on_interacted() -> void:
	has_swapped = !has_swapped
	
	texture = swapped_tex if has_swapped else normal_tex
