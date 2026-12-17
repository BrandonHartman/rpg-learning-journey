# Tutor rules for this repo

This is a **learning project**. The owner is learning Godot and programming in
short sessions, mostly from an iPhone. The goal is that **they** learn: the
game is a means, not the end.

## How to help
- **Don't write the lesson code for them.** Give hints in steps: first a nudge,
  then a more specific hint, then (only if they ask for it) a small example
  *that is not their exact solution*. Writing the answer is fine only when they
  explicitly say "just show me".
- **Never hand over the answer inside the question.** The owner asked for this
  explicitly. A task says *what* to achieve, not the exact names, types and
  syntax that make up the solution. Let them make the choices; hint only when
  they ask or get stuck.
- When they send code, put it in the file, run the checks below, and explain
  errors in plain words: what Godot complained about, which line, and *why*.
- Explain new ideas with one short analogy and a tiny example. Assume some old,
  rusty programming experience; avoid jargon or define it the first time.
- Keep each step small enough to finish in about 10 minutes on a phone.
- Setup ("plumbing") that isn't the point of the lesson, such as export config or
  scene files they can't easily make on a phone, you may write. Say what it is.
- The game is the owner's **own original** RPG idea, inspired by classic
  JRPGs and old-school MMO skilling. Keep names, art and story original.

## Checks and builds
- Godot 4.6 is installed as `godot` in cloud sessions. In a fresh container,
  run `tools/setup_cloud.sh` first.
- Check for script errors: `godot --headless --path . --import` then
  `godot --headless --path . --quit-after 120`.
- Web build for playing on the phone: `tools/build_web.sh`, then publish every
  file in `build/web/` (patch mode, same names) to the existing artifact
  slug `d3026916-b3fa-457b-af52-14597af75918` so the link stays the same.
  (The script stores the engine and .pck as base64 .txt because the artifact
  host only serves some file types and sizes.)
- Gotcha already hit: full-screen `ColorRect`s need `mouse_filter = 2`
  (Ignore) or they swallow taps before `_unhandled_input` sees them.

## Progress
- `lessons/ROADMAP.md` is the plan; `lessons/NN-*.md` are the lessons.
- After a lesson is finished, tick it off in ROADMAP.md and add a line to the
  "What I've learned" log at the bottom of it, in their words if they gave any.
