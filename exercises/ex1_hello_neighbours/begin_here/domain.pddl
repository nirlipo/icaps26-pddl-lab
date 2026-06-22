; =============================================================================
; Exercise 1: Hello Neighbors
; ICAPS 2026 Summer School - PDDL Classical Planning Tutorial Lab
;
; STEP A: Propositional hello-world (no types)
;   -> get a plan first, then extend
;
; STEP B: Add :typing and parameterise the action
;   -> say hello to ONE named neighbor
;
; STEP C: Say hello to ALL neighbors
;   -> every neighbor in :objects must be greeted
;
; Debugging tip: if the planner returns "no plan found", set a suspected
; precondition as the :goal and re-run - if it still fails, a state satisfying the precondition is
; unreachable and the bug is in :init or an earlier action.
; =============================================================================

(define (domain hello-neighbors)

    ; TODO (Step B): add :typing to the requirements list
    (:requirements :strips :negative-preconditions)

    ; TODO (Step B): add a :types section and declare the `neighbor` type
    ;   (:types neighbor)

    (:predicates
        ; TODO (Step B): add a `?n - neighbor` parameter to this predicate
        (greeted)
    )

    ; TODO (Step B): add `?n - neighbor` parameter and update precondition/effect
    (:action hello
        :parameters ()
        :precondition (and
            (not (greeted))
        )
        :effect (and
            (greeted)
        )
    )

)
