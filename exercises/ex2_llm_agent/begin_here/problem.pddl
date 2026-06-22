; =============================================================================
; Exercise 2: LLM Tool-Calling Agent - problem file (begin_here)
; =============================================================================
;
; The agent must:
;   - Search for and read source1, source2, source3
;   - Write summary1 (requires all sources read)
;   - Send summary1 by email
;   - Complete the task
;
; Debugging: if the planner returns no plan, try:
;   (:goal (document_located source1)) -- is searching possible?
;   (:goal (document_read source1))    -- is reading possible?
;   (:goal (context_ready))            -- are all sources reachable?
;   (:goal (document_written summary1)) -- is writing reachable?
; =============================================================================

(define (problem agent-task-1)
    (:domain llm-agent)

    (:objects
        ; Step 1-2: documents are domain :constants (referenced by name in complete_task)
        ; TODO (Step 3): uncomment these lines and remove them from domain :constants
        ;   once complete_task uses forall instead of hardcoded names
        ; source1 source2 source3 - document
        ; summary1 - document
    )

    (:init
        ; sources exist but must be searched before they can be read
        (document_exists source1)
        (document_exists source2)
        (document_exists source3)
        (is_source source1)
        (is_source source2)
        (is_source source3)

        ; summary document exists and is already located (agent creates it)
        (document_exists summary1)
        (document_located summary1)
        (is_summary summary1)

        ; STEP 1 shortcut: summary1 is pre-written and draft-finished so send_email is reachable
        ; TODO (Step 2): remove both lines once write_summary is implemented
        (document_written summary1)
        (notify_draft_finished summary1)

        ; summary must be sent to complete task
        (required_email summary1)

        ; tools available
        (tool_available search)
        (tool_available read_file)
        (tool_available write_file)
        (tool_available send_email_tool)
    )

    (:goal
        (task_complete)
    )
)
