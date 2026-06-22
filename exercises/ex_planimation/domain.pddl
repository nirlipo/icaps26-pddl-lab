; =============================================================================
; Planimation Live Demo - BlocksWorld domain
; ICAPS 2026 Summer School - PDDL Classical Planning Tutorial Lab
; =============================================================================

(define (domain blocksworld)

    (:requirements :strips :typing :negative-preconditions)

    (:types block)

    (:predicates
        (on      ?a ?b - block)
        (clear   ?a - block)
        (ontable ?a - block)
        (holding ?a - block)
        (handempty)
    )

    (:action pickup
        :parameters (?a - block)
        :precondition (and (ontable ?a) (handempty) (clear ?a))
        :effect (and
            (holding ?a)
            (not (handempty))
            (not (clear ?a))
            (not (ontable ?a))
        )
    )

    (:action unstack
        :parameters (?a ?b - block)
        :precondition (and (on ?a ?b) (handempty) (clear ?a))
        :effect (and
            (holding ?a)
            (not (handempty))
            (not (clear ?a))
            (clear ?b)
            (not (on ?a ?b))
        )
    )

    (:action putdown
        :parameters (?a - block)
        :precondition (holding ?a)
        :effect (and
            (ontable ?a)
            (not (holding ?a))
            (handempty)
            (clear ?a)
        )
    )

    (:action stack
        :parameters (?a ?b - block)
        :precondition (and (holding ?a) (clear ?b))
        :effect (and
            (on ?a ?b)
            (not (holding ?a))
            (handempty)
            (not (clear ?b))
            (clear ?a)
        )
    )

)
