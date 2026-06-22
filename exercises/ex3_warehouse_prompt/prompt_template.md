# Exercise 3: LLM-Generated PDDL — Warehouse Robot Domain
## ICAPS 2026 Summer School — PDDL Classical Planning Tutorial Lab

---

## Your Task

Use the prompt template below with any LLM (ChatGPT, Claude, Gemini, etc.) to generate a PDDL domain and problem file for a warehouse robot delivery scenario.

Then **validate and debug** the output using VAL and a planner.

---

## Prompt Template

Copy the block below, fill in the `[BRACKETED]` parts if you want to customise, and paste it into your LLM of choice.

```
You are a PDDL modeling expert. Generate a valid PDDL 2.1 classical planning domain
and a small test problem for the following scenario.

--- SCENARIO ---
Domain name: warehouse-robot
Objects:
  - robots   (type: robot)     — one robot named robot1
  - packages (type: package)   — three packages: pkg1, pkg2, pkg3
  - locations (type: location) — four locations: depot, shelf_a, shelf_b, delivery

Key actions:
  1. move(robot, from-location, to-location)
     - precondition: robot is at from-location
     - effect: robot is now at to-location, not at from-location
  2. pick_up(robot, package, location)
     - precondition: robot is at location, package is at location,
       robot is not holding anything
     - effect: robot is holding package, package is no longer at location
  3. drop_off(robot, package, location)
     - precondition: robot is at location, robot is holding package
     - effect: package is now at location, robot is no longer holding package

Constraints:
  - A robot can hold at most ONE package at a time (capacity = 1)
  - A robot must be at the same location as a package to pick it up

Problem:
  - robot1 starts at depot
  - pkg1 is at shelf_a, pkg2 is at shelf_b, pkg3 is at shelf_a
  - Goal: all three packages are at delivery

--- REQUIREMENTS ---
Use ONLY: :strips :typing :negative-preconditions
Do NOT use temporal planning, numeric fluents, or durative actions.
Output ONLY valid PDDL — no prose explanation, no markdown fences.
Produce TWO files: domain.pddl first, then problem.pddl.
```

---

## Validation Workflow

After pasting the LLM output into `editor.planning.domains` or VS Code:

1. **Run VAL** — look for syntax/semantic errors
   - Common issues: missing predicate in `:init`, wrong parameter order, typo in type name
2. **Check requirement flags** — does the domain use features not declared in `:requirements`?
3. **Run BFWS (FF parser)** — does the planner find a plan?
   - If not: try `(:goal (at robot1 delivery))` to check robot mobility
   - Then try `(:goal (holding robot1 pkg1))` to check pick_up
4. **Inspect the plan** — does the sequence of actions make sense? Does it have the layout you had in mind? Are the rooms and delivery area connected the way you wished they were? 
5. **Scale up** — use the Misc PDDL Generators plugin to create a larger grid problem

---

## Best Practices for PDDL Prompting

| Rule | Why |
|------|-----|
| Spell out every action's preconditions and effects explicitly | LLMs hallucinate effects they weren't told about |
| Specify `:requirements` flags by name | Prevents LLMs from adding `:adl` or `:fluents` you don't want |
| Ask for a SMALL test problem | Easier to debug; scale up after validation |
| Always run VAL before trusting a plan | Syntactic validity ≠ semantic correctness |
| Test sub-goals if the full goal fails | Isolate which action is broken |

---

## What to Discuss

After the exercise:
- What did the LLM get wrong in your group?
- Was the error syntactic (VAL caught it) or semantic (plan was wrong)?
- How many rounds of prompting did it take to get a valid, correct domain?

---

## Bonus: Generate a Planimation Animation Profile

Once you have a working domain and problem, use the prompt below to generate an **Animation Profile** (AP) — a PDDL-like file that tells Planimation how to visualise the plan.

Load the AP alongside your domain and problem in `editor.planning.domains` (Planimation plugin) to see the plan animated.

> ⚠️ **Important:** The Animation Profile must reference the **exact predicate names and parameter signatures** from the domain your LLM generated in the previous step. If the LLM used different names (e.g. `robot-at` instead of `at`, or `carries` instead of `holding`), update the predicate names in the prompt below before running it — otherwise the AP will not match your domain.

### Animation Profile Prompt

```
You are a Planimation animation profile expert.

A Planimation Animation Profile (AP) is a PDDL-like file that describes how to
visualise a plan. Its top-level structure is:

  (define (animation <domain-name>)
    <predicate-rules>
    <visual-objects>
    <image-data>   ; optional
  )

--- LANGUAGE CONSTRUCTS ---

1. (:predicate <name>
     :parameters (<param-list>)
     [:priority <int>]        ; optional: lower fires first (default 1)
     :effect (
       <position-rules>
     )
   )
   Position rules bind visual properties of objects to values derived from
   the current state. Common rules:
     (equal  (?obj x) (?other x))          ; same x as another object
     (equal  (?obj y) (add (?other y) N))  ; offset by N pixels
     (assign (?obj x) (function distributex (objects ?obj) (settings (spacebtwn N))))
                                            ; spread objects evenly, N px apart
     (assign (?obj prop) (function align_middle (objects ?x ?y)))
                                            ; centre ?x between two objects

2. (:visual <label>
     :type default | custom | predefine
     ; default  = one visual per PDDL object of this type (matched by type name)
     ; custom   = one or more explicitly named objects not in the PDDL problem
     ; predefine = a fixed named object (named explicitly in :objects)
     [:objects (<name-list>) | <name>]   ; required for custom/predefine
     :properties (
       (prefabImage <img-key>)   ; e.g. img-square, img-block, img-claw
       (showName TRUE|FALSE)
       (x <value>)               ; Null = set by predicate rules
       (y <value>)               ; 0 = bottom of canvas
       (color <value>)           ; RANDOMCOLOR, BLACK, #hex
       (width  <int>)
       (height <int>)
       (depth  <int>)            ; z-order; higher = in front
     )
   )

3. (:image (<key> <base64-png-data>)) ;embed sprite images

--- YOUR TASK ---
Generate a Planimation Animation Profile for the warehouse-robot domain below.

Domain name: warehouse-robot
Types:    robot, package, location
Objects:  robot1 | pkg1, pkg2, pkg3 | depot, shelf_a, shelf_b, delivery

Predicates:
  (at         ?r - robot    ?l - location)  robot is at a location
  (pkg_at     ?p - package  ?l - location)  package is at a location
  (holding    ?r - robot    ?p - package)   robot is holding a package
  (hand_empty ?r - robot)                   robot's hand is empty

Design decisions:
- Use :type default for robot and package (one visual per PDDL object)
- Use :type predefine for each location (fixed positions on canvas)
- Spread locations across a 500x300 canvas:
    depot at x=60, shelf_a at x=200 y=200, shelf_b at x=200 y=60,
    delivery at x=380
- (at ?r ?l)     -> robot snaps to location x,y
- (pkg_at ?p ?l) -> package snaps to location x, offset slightly in y
                    so robot and package do not overlap
- (holding ?r ?p) -> package follows robot x,y exactly
- Use img-square as prefabImage for all objects (no custom sprites needed)
- Give locations a large width/height so they are visible backdrops;
  give robots and packages smaller sizes

For each of the four visual types (robot, package, location, board/floor),
find a suitable small royalty-free icon or clipart that fits the warehouse
theme, encode it as a base64 PNG string, and embed it using:
  (:image (img-robot    <base64-data>))
  (:image (img-package  <base64-data>))
  (:image (img-location <base64-data>))
  (:image (img-board    <base64-data>))

Query an online tool to convert the image to base64.
Then reference those keys in the prefabImage properties instead of img-square.
Keep each PNG small (32x32 or 64x64 pixels) so the base64 string is compact.

Output ONLY the animation profile PDDL — no prose, no markdown fences.
Start with: (define (animation warehouse-robot)
```

### Loading the Animation Profile

1. In `editor.planning.domains`, open the Planimation plugin
2. Load all three files: `domain.pddl`, `problem.pddl`, and your AP file
3. Run the planner — Planimation will animate each step of the plan

### What to Try

- Does the robot move between locations?
- Does the package follow the robot when held?
- Does the package appear at the delivery location at the end?
- Try tweaking `x`/`y` values in the AP to improve the layout
