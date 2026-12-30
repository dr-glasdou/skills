---
name: debug
description: "Investigate and fix bugs, regressions, failed tests and runtime errors using evidence and root-cause analysis."
---

# Debug
1. Establish expected vs observed behavior; reproduce with the smallest faithful command, request or fixture when possible.
2. Trace inputs, state, outputs and relevant logs to the first incorrect transition. Form a specific hypothesis and test it; separate observations from inference.
3. If two attempts based on the same assumption fail, explicitly test that assumption and alternative explanations before editing again.
4. Fix the owning layer. Avoid swallowing errors, arbitrary timeouts, blanket guards or fallback values that hide invalid state. A legitimate edge state may need a guard.
5. When a focused test is practical, write and run it before the fix, confirm it fails for the intended reason, then rerun it after the fix. Run relevant checks and repeat the original repro. If not reproducible, document evidence and remaining uncertainty without pretending the fix is verified.
