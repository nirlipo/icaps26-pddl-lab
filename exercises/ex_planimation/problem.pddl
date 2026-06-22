; =============================================================================
; Planimation Live Demo - BlocksWorld problem
; Initial: A on B, B on table, C on table
; Goal:    B on A, A on table, C on table
; (reversal of A/B stack - clear animation of unstack -> putdown -> stack)
; =============================================================================

(define (problem blocks-demo)
    (:domain blocksworld)

    (:objects a b c - block)

    (:init
        (on a b)
        (ontable b)
        (ontable c)
        (clear a)
        (clear c)
        (handempty)
    )

    (:goal
        (and
            (on b a)
            (ontable a)
            (ontable c)
        )
    )
)
