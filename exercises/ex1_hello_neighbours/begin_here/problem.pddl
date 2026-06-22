; =============================================================================
; Exercise 1: Hello Neighbors - problem file
; =============================================================================

(define (problem greet-the-room)
    (:domain hello-neighbors)

    ; TODO (Step B): uncomment and fill in the :objects section
    ;   (:objects alice bob carol - neighbor)

    (:init
        ; nothing to initialise - the world starts with no hellos said
    )

    (:goal
        ; TODO (Step B): update goal to greet one specific neighbor
        ; TODO (Step C): update goal to greet ALL neighbors
        ;   (and (greeted alice) (greeted bob) (greeted carol))
        (greeted)
    )
)
