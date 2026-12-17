extends CharacterBody2D
## The hero. Lesson 1: make them walk to wherever you tap.
## Read lessons/01-tap-to-move.md first, then fill in the TODOs below.

# How fast the hero walks, in pixels per second.
# "@export" lets you change it later in the Godot editor's Inspector.
@export var speed: float = 120.0

# TODO 1: make a variable that remembers WHERE the hero is walking to.
# Hint: it is a position, so its type is Vector2.


func _ready() -> void:
	# _ready() runs once, when the hero first appears in the game.
	# TODO 2: so the hero doesn't run off at the start, set your target
	# to where the hero is standing right now.
	pass


func _unhandled_input(event: InputEvent) -> void:
	# Godot calls this for every tap, click and key press.
	# TODO 3: if the event is a tap/click that was just PRESSED,
	# set your target to the place that was tapped.
	pass


func _physics_process(delta: float) -> void:
	# Godot calls this about 60 times every second.
	# TODO 4: if the hero is still far from the target, walk toward it.
	# Otherwise, stand still.
	pass
