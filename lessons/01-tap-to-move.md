# Lesson 01: Tap to move

**Goal:** tap anywhere on the screen and the blue box (your hero) walks there.
That's the old-school MMO way of moving, and it works on a phone.

**File you'll edit:** `scripts/player.gd`
**Time:** four mini-steps of about 10 minutes each. Stopping between steps is fine.

---

## The big idea: the game loop

A game is a loop that runs about 60 times a second. Each time it runs, the game
checks for input, moves things a little, then draws the picture. Godot runs
this loop for you. You only fill in **functions** that Godot calls at the
right moments:

| Function | When Godot calls it |
|---|---|
| `_ready()` | Once, when the node appears |
| `_unhandled_input(event)` | Every time there's a tap, click or key press |
| `_physics_process(delta)` | Every frame, about 60 times a second |

`delta` is how many seconds passed since the last frame (about 0.016).

---

## Step 1: Remember where to go (TODO 1)

A **variable** is a labeled box that holds a value. You already have one:

```gdscript
@export var speed: float = 120.0
```

That's `var`, then a name, then `: type`, then `= starting value`.

Positions in 2D are **`Vector2`** values: an `x` (left/right) and a `y`
(up/down). Note that in Godot, **y gets bigger going DOWN** the screen.

```gdscript
var spawn_point: Vector2 = Vector2(100, 50)   # an example, not your answer
```

👉 **Your task:** under TODO 1, make a variable for where the hero is heading.
Name it something clear, like `target`. You can skip the starting value,
because Step 2 sets it.

## Step 2: Don't run off at the start (TODO 2)

Every `Node2D` (your hero is one) has a built-in `position` that holds where it
is right now.

👉 **Your task:** in `_ready()`, set your target to the hero's current
position. Replace `pass` with your line. (`pass` means "do nothing" and is only
there so an empty function is allowed.)

## Step 3: Hear the tap (TODO 3)

`event` can be many kinds of things: a key, a mouse click, a touch. On the
phone, Godot turns taps into **mouse button** events for us, so you need to
check two things:

1. Is this event a mouse button? Use `is`: `if event is InputEventMouseButton:`
2. Was it just pressed down, and not released? Events have a true/false
   `pressed` property.

You can combine two checks with `and`.

To find *where* the tap was in the game world, use the built-in
function `get_global_mouse_position()`.

👉 **Your task:** if both checks are true, set your target to the tap's
position.

## Step 4: Walk there (TODO 4)

Here are some tools Vector2 has (`a` and `b` are both Vector2):

- `a.distance_to(b)`: how far apart they are (a number)
- `a.direction_to(b)`: an arrow of length 1 pointing from a to b

`CharacterBody2D` has a built-in `velocity` (a Vector2, pixels per second).
After you set it, call `move_and_slide()` and Godot moves the hero, handling
`delta` for you.

👉 **Your task:**
- If the hero is **more than a few pixels** (try 4) from the target: set
  `velocity` to the direction to the target, multiplied by `speed`.
- Otherwise, set `velocity` to `Vector2.ZERO` (standing still).
- Either way, call `move_and_slide()` at the end.

🤔 *Why "more than 4 pixels" and not "not equal"?* Try it with `!=` afterwards
and watch what happens. Explaining why is a good question to ask Claude.

---

## When you're done
Send your code. Claude will check it, build the web version, and give you a
link to play it on your phone.

## Bonus ideas (optional)
- Change `speed` and the box color (in `scenes/player.tscn`, look for `color =`).
- Make the hero **face** where it's walking: there's a `scale.x` trick.
- Show a little marker where you tapped.
