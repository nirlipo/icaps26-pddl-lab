# PDDL in Classical Planning, Hands-On Tutorial Lab

**Instructor:** Nir Lipovetzky, The University of Melbourne

**Contact:** firstname.surname@unimelb.edu.au | https://nirlipo.github.io

**Event:** ICAPS 2026 Summer School, 22 June 2026

---

## Overview

A 1.5-hour hands-on tutorial that takes you from STRIPS basics to ADL extensions and
LLM-assisted modeling. You will model domains and problems, run a planner, read parser
and validation (VAL) errors, debug with the *goal-as-test* strategies, and use an LLM to
generate a domain and check it.

By the end you should be able to:

1. Write a PDDL **domain** and **problem** file from scratch
2. Run a planner in `editor.planning.domains` and in VS Code
3. Read and act on **VAL** and **parser** errors
4. Debug a model using the **goal-as-test** strategies
5. Use **ADL** features: conditional effects (`when`), `forall`, `exists`
6. Prompt an LLM to generate PDDL, then validate and fix the result

**Slides:** [slides/Lab01_PDDL_Intro.pdf](slides/Lab01_PDDL_Intro.pdf)

> **Note:** This repository contains the **exercise scaffolds only**. The reference
> solutions are withheld so you get the most out of the lab. Work in each `begin_here/`
> folder. Solutions are available from the instructor after the session.

---

## Setup

You can do everything in the browser, or work offline in VS Code.

**Browser (recommended to start):** open <https://editor.planning.domains>.

**VS Code (offline):**
1. Install [VS Code](https://code.visualstudio.com) and the **PDDL** extension
   (search "PDDL" in the Extensions panel).
2. (Optional) From the PDDL overview tab, download the Plan Validator (VAL) and set the parser path.
3. In `editor.planning.domains` → **Sessions → Work offline**, save the session to a local
   folder, then open it in VS Code.

The default planner is **BFWS (FF parser)**. Try **LAMA-First** (FD parser) for a second
opinion on errors, and **FI** for diverse plan sets.

---

## Exercises

### Exercise 1, Hello Neighbours (≈15 min)
STRIPS basics: closed-world assumption, typed objects, parameterised actions.

- **A.** Get a propositional plan, run as-is, then fix each TODO.
- **B.** Add `:typing` and a `neighbour` type; parameterise `hello` to greet one neighbour.
- **C.** Update the goal to greet *all three* neighbours (alice, bob, carol).

Scaffold: [`exercises/ex1_hello_neighbours/begin_here/`](exercises/ex1_hello_neighbours/begin_here/)
Open read-only session: <https://editor.planning.domains/#read_session=qtIRsYMjc6>
*(in the editor, Session → Save to create your own writable copy)*

---

### Exercise 2, LLM Tool-Calling Agent
Model an AI assistant that reads source documents, writes a summary, and emails it.
Introduces ADL: `forall`, `when`, and the `:constants` vs `:objects` distinction.

- **Step 1 (STRIPS):** implement `read_document` and `send_email`. `:init` seeds
  `(document_written summary1)` so `send_email` is reachable. Run the planner, validate with VAL.
- **Step 2 (ADL: `forall`, `when`):** add `mark_sources_read` (checks all sources are read,
  flags context ready) and `write_summary` (always notifies a draft started; marks the
  document written only when the context is ready). Remove the Step 1 shortcut facts.
- **Step 3 (ADL: `forall`):** replace `complete_task`'s hardcoded precondition with a
  universal one, the task is complete when every document that must be emailed has been
  sent. Move documents from `:constants` to `:objects`.

Scaffold: [`exercises/ex2_llm_agent/begin_here/`](exercises/ex2_llm_agent/begin_here/)
Open read-only session: <https://editor.planning.domains/#read_session=V3V4fAGrEK>

> **Debug challenge:** remove `(document_exists summary1)` from `:init`. What error do you
> get? Use goal-as-test to find the broken precondition.

---

### Exercise 3, Generate the Warehouse Domain (≈15 min)
LLM-assisted PDDL generation: structured prompting, VAL validation, sanity-checking the plan.

1. Use the prompt template with the LLM of your choice.
2. Paste the output into `editor.planning.domains` or VS Code.
3. Run **VAL**, note any errors.
4. Fix errors and run **BFWS**, does the planner find a plan?
5. Inspect the plan, does it make sense?

**Bonus:** ask the LLM to add a `charge` action (robot charges at the depot). Does it break the plan?

Prompt template: [`exercises/ex3_warehouse_prompt/prompt_template.md`](exercises/ex3_warehouse_prompt/prompt_template.md)

---

## Live Demos

### Planimation, BlocksWorld
Animate a plan step-by-step with a declarative animation profile (`*_AP.pddl`).
Load the domain and problem in `editor.planning.domains`, get a plan, then
Plugins → **Planimation** → load `blocksworld_AP.pddl` and press Play.

Files: [`exercises/ex_planimation/`](exercises/ex_planimation/)

### Misc PDDL Generators plugin
Generate grid / network / counting problems instantly (correct by construction) to stress-test
a domain. In `editor.planning.domains`: Plugins → **Misc PDDL Generators**.

---

## Debugging: Goal-as-Test Strategies

When a planner returns *no plan*, set suspect predicates as the goal and re-run:

1. **Goal decomposition**, add one goal at a time; find the smallest unreachable subset.
2. **Binary search / landmark**, set a "half-way" goal (a fact every plan must pass through);
   narrow whether the bug is upstream (near `:init`) or downstream (near the goal).
3. **Action preconditions**, set one precondition of an expected-executable action as the goal;
   add preconditions one at a time until you find the unreachable one.

---

## Tools

| Tool | Link |
|------|------|
| editor.planning.domains (browser IDE) | <https://editor.planning.domains> |
| VS Code PDDL extension | <https://marketplace.visualstudio.com/items?itemName=jan-dolejsi.pddl> |
| planutils (local planners) | <https://github.com/AI-Planning/planutils> |
| planning-as-a-service (MCP/server) | <https://github.com/AI-Planning/planning-as-a-service> |
| Planimation profiles | <https://github.com/planimation/documentation> |
| L2P (LLMs as planning formalizers) | <https://github.com/AI-Planning/l2p> |
| BFWS planner | <https://github.com/nirlipo/BFWS-public> |

---

## Further Reading

**Books**
- Haslum, Lipovetzky, Magazzeni & Muise (2019) *An Introduction to the Planning Domain
  Definition Language*, Synthesis Lectures on AI and ML.
- Ghallab, Nau & Traverso (2004) *Automated Planning: Theory and Practice*.
- Geffner & Bonet (2013), *A Concise Introduction to Models and Methods for Automated Planning*, Synthesis Lectures on AI and ML.

**LLMs + Planning (work in our research group and pointer to a survey)**
- Huang, Lipovetzky & Cohn (AAAI 2025) *Planning in the Dark*, LLM-symbolic pipeline without experts.
- Huang, Cohn & Lipovetzky (ICAPS 2025) *Chasing Progress, Not Perfection*, fine-tuning / CoT / RL for plan generation.
- Tantakoun, Muise & Zhu (ACL 2025) *LLMs as Planning Formalizers*, survey of ~80 papers.

---

<!-- INSTRUCTOR NOTES (not for students), keep private, do not publish:
     Writable editor sessions:
       Ex1: https://editor.planning.domains/#edit_session=scOGmqmErLc113u
       Ex2: https://editor.planning.domains/#edit_session=QaXZFNmrvbo2LdO
       Ex3: (create session, then add #read_session=... above and #edit_session=... here)
     Reference solutions live in the working repo under exercises/*/solution/ and are
     intentionally NOT copied into this public repo. -->
