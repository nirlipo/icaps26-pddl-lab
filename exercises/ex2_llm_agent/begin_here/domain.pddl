; =============================================================================
; Exercise 2: LLM Tool-Calling Agent - scaffold (begin_here)
; ICAPS 2026 Summer School - PDDL Classical Planning Tutorial Lab
;
; Scenario: model an AI assistant that sequences tool calls to:
;   1. Search for and read all required source documents
;   2. Write a summary document (only after all sources are read)
;   3. Send the summary by email
;   4. Mark the task complete (only after all required emails are sent)
;
; STEP 1 (STRIPS): search_document and complete_task are provided.
;   Students implement read_document and send_email.
;   - :init seeds (document_written summary1) and (notify_draft_finished summary1)
;     so send_email is reachable without write_summary.
;   - complete_task uses a hardcoded STRIPS precondition (all sources read +
;     email sent) so (task_complete) is reachable.
;   -> Run the planner, get a full plan, validate with VAL.
;
; STEP 2 (ADL - conditional effects):
;   -> add mark_sources_read action (sets context_ready)
;   -> implement write_summary:
;        unconditional: (notify_draft_started ?d)
;        conditional:   (when (context_ready)
;                         (and (document_written ?d)
;                              (notify_draft_finished ?d)))
;   -> update send_email precondition to require (notify_draft_finished ?d)
;   -> remove shortcut facts from :init (problem.pddl)
;
; STEP 3 (ADL - forall):
;   -> replace complete_task's hardcoded precondition with a universally
;      quantified condition: the task is complete when every document that
;      is required to be emailed has actually been sent
;   -> move documents from :constants to :objects in the problem file
;
; Debugging tip: if (task_complete) is unreachable, use goal-as-test:
;   set (:goal (document_read source1))      -- is reading possible?
;   set (:goal (context_ready))              -- are all sources read?
;   set (:goal (notify_draft_finished summary1)) -- did write_summary fire?
; =============================================================================

(define (domain llm-agent)

    (:requirements :strips :typing :negative-preconditions
                   :conditional-effects :universal-preconditions)

    (:constants
        ; tools: domain infrastructure, present in every problem
        search read_file write_file send_email_tool - tool
        ; documents: named here because complete_task (Step 1) references them directly
        ; TODO (Step 3): move to :objects in problem.pddl once forall replaces hardcoded names
        source1 source2 source3 - document
        summary1 - document
    )

    (:types
        document   ; source_doc, summary_doc, email_doc
        tool       ; search, read_file, write_file, send_email
    )

    (:predicates
        ; document state
        (document_exists  ?d - document)      ; document is available to read/write
        (document_located ?d - document)      ; document has been found via search
        (document_read    ?d - document)      ; document has been read
        (document_written ?d - document)      ; document has been written/created
        (is_source ?d - document)             ; ?d is a source document (given)
        (is_summary ?d - document)            ; ?d is the summary document (given)
        (email_sent ?d - document)            ; email containing ?d has been sent
        (required_email ?d - document)        ; ?d must be sent to complete task
        (notify_draft_started ?d - document)  ; write_summary was called (always fires)
        (notify_draft_finished ?d - document) ; write_summary completed (fires when context_ready)

        ; task state
        (context_ready)     ; all sources have been read - summary can be written
        (task_complete)     ; all required emails sent

        ; tool state
        (tool_available ?t - tool)
    )

    ; Step 1: search_document - provided
    (:action search_document
        :parameters (?d - document)
        :precondition (and
            (tool_available search)
            (document_exists ?d)
            (not (document_located ?d))
        )
        :effect (and
            (document_located ?d)
        )
    )

    ; TODO (Step 1 - STRIPS): implement read_document
    ;   Read a located document so its content is available.
    ;   Precondition: the read_file tool is available, the document has been located, and not yet read
    ;   Effect: the document is read
    (:action read_document
        :parameters (?d - document)
        :precondition (and
            ; TODO
        )
        :effect (and
            ; TODO
        )
    )

    ; TODO (Step 1 - STRIPS): implement send_email
    ;   Send a written document by email.
    ;   Precondition: the send_email tool is available, the document has been written, and not yet sent
    ;   Effect: the email is sent
    (:action send_email
        :parameters (?d - document)
        :precondition (and
            ; TODO
        )
        :effect (and
            ; TODO
        )
    )

    ; TODO (Step 2 - ADL): add mark_sources_read action
    ;   Sets (context_ready) once every source document has been read.
    ;   Precondition: not already set + all sources have been read
    ;                 (hint: use forall with imply to relate is_source and document_read)
    ;   Effect: (context_ready)

    ; TODO (Step 2 - ADL): implement write_summary
    ;   precondition: tool write_file must be available; (is_summary ?d) (document_exists ?d) (not (document_written ?d))
    ;   effect: it should always notify that a draft has been started, but only mark the
    ;   document as written (and notify that it has finished) if the context was ready.
    (:action write_summary
        :parameters (?d - document)
        :precondition (and
            ; TODO
        )
        :effect (and
            ; TODO
        )
    )


    ; TODO (Step 3 - ADL): replace the hardcoded precondition for Step 1 with a universal condition:
    ;   the task is complete when every document that must be emailed has been sent
    ;   (hint: use forall with imply to relate required_email and email_sent)
    (:action complete_task
        :parameters ()
        :precondition (and
            (document_read source1)
            (document_read source2)
            (document_read source3)
            (email_sent summary1)
        )
        :effect (and
            (task_complete)
        )
    )

)
