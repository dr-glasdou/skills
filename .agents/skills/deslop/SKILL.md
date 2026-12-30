---
name: deslop
description: "Clean unnecessary AI-generated code and prose within the changed scope; use during final implementation review or explicit cleanup."
---

# Deslop
Review only relevant changed code unless broader cleanup is requested. Remove obvious comments, one-use wrappers when clearer inline, unjustified interfaces, duplicate utilities, speculative configuration, dead branches and unnecessary dependencies. Simplify control flow and naming. Keep meaningful domain boundaries, legitimate validation, framework-required layers, error context, accessibility and tests. Do not remove safety checks to reduce lines. Prefer concise natural prose and avoid repeated summaries. Run affected verification after edits.
