---
name: autonomous-workflow
description: Mandatory spec-driven execution cycle. Classify, specify, ADR, TDD, implement, verify, review, present, commit.
license: MIT
compatibility: opencode
metadata:
  audience: developers
  workflow: execution
---

Continue autonomously until the entire task is complete.
Do not stop after intermediate summaries.
Only stop if blocked by missing information.

Every task. No exceptions. No partial completions. No auto-commits.

## Anti-Patterns

- "Here's the code, let me know if you want me tu run it": NO
- "I've implemented the changes" without spec: NO
- Committing without human approval: NO - NEVER
- Skipping ADR because "it's a small change": NO
- Writing tests after implementation: NO - TDD only
- Skipping presentation for human review: NO