---
id: "1.5"
title: "The Scientific Method, Basic Statistics, Human Factors (Checklists, Two-Person Rules, Blameless Incident Reviews), Preventive Maintenance Calendars & Mandatory 'Why This Rule Exists' Notes"
volume: 1
part: 1
version: "1.1"
scaffolding: false
tier: "village"
depends_on: ["1.1", "1.2", "1.3", "1.4"]
page_budget: 30
diagram_ratio_target: 0.41
fact_audit_status: "unverified"
fact_verified_by: []
---

# 1.5 Scientific Method and Human Factors

## Scientific Method

[METHOD] Treat every local improvement as a test.
Separate an observation from a guess.
Change one major variable at a time.
Keep a control, where practical.
Record results and repeat key tests.

Test sequence:

1. State the problem.
2. Record the baseline.
3. Form a reversible hypothesis.
4. Define a pass and fail limit.
5. Run the controlled test.
6. Record the result.
7. Repeat with an independent operator.
8. Publish the update or reject the change.

[METHOD] Compare local process changes against a recorded baseline.
Hold empirical limits and locked compatibility specifications fixed.
Record results before adopting a changed method (Box, Hunter, & Hunter, 2005; Shewhart, 1939).

Use this rule to improve furnaces, soil practice, water filters, and shop layouts.
Never localize thermodynamics, stoichiometry, toxicity, or lethal limits.

```diagram-spec
id: fig-1-5-01
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Observation
  - Baseline
  - Hypothesis
  - Test
  - Independent repeat
  - Approved update
labels_exact:
  - "OBSERVE"
  - "BASELINE"
  - "TEST"
  - "REPEAT"
  - "UPDATE"
```

## Human Factors

Design for fatigue, distraction, hearing loss, and low light.
Use clear labels and short procedures.
Place controls so one wrong direction cannot hide.

[METHOD] Apply a two-person rule to isolation, hazardous dosing, pressure release, and trade-critical dimensions.
One person acts.
The second person verifies the actual state.

> **Why This Rule Exists:** Independent verification catches uncontrolled isolation, dosing, pressure, or dimensional errors before release.

Use closed-loop communication:

* State the limit.
* Repeat the instruction.
* Confirm the observed position.
* Act only after confirmation.

## Checklists

Create checklists for repeated tasks.
List only actions that must be observed.
Include a named stop condition.
Require a signature after completion.

Do not convert a checklist into a memory exercise.
Read it aloud at the work site.

## Blameless Review

Run a review after a near miss or failure.
Protect the reporter from blame.
Find the broken control, not the guilty person.
Separate human error from system design.

Review fields:

| Field | Record |
|---|---|
| Event | Observable facts |
| State | Equipment and environmental condition |
| Barrier | Control that failed or worked |
| Immediate cause | Direct event |
| System cause | Process, training, or design gap |
| Correction | Reversible action |
| Verification | Independent evidence |
| Owner | Named responsible person |

[METHOD] Close each correction only after an independent check.
Archive the review and its checklist update.

```diagram-spec
id: fig-1-5-02
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Incident
  - Evidence
  - Blameless review
  - Barrier correction
  - Independent verification
labels_exact:
  - "EVENT"
  - "EVIDENCE"
  - "REVIEW"
  - "CORRECT"
  - "VERIFY"
```

## Preventive Maintenance

Use a calendar tied to [1.2].
Separate inspection, lubrication, cleaning, calibration, and replacement.
Record due date, actual date, result, and next due date.

[METHOD] Replace an uncertain maintenance part at its approved interval.
Do not extend an interval because the part appears sound.

> **Why This Rule Exists:** Latent wear can remain invisible until a load, heat, or vibration cycle triggers failure.

```diagram-spec
id: fig-1-5-03
type: schematic
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Maintenance calendar
  - Equipment tag
  - Due task
  - Inspection card
  - Recheck signature
labels_exact:
  - "DUE"
  - "INSPECT"
  - "LOG"
  - "TAG"
  - "RECHECK"
```

# Preventive Maintenance & Failure Modes

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Checklist review | Monthly | Unused or repeated ambiguous step | Rewrite and test with a supervised operator |
| Blameless review | After each near miss | Fault redirected to a person | Pause, protect reporting, and review barriers |
| Test record | Before any approval | Missing baseline or repeat | Reject the result and repeat the test |
| Maintenance calendar | Weekly | Overdue or missing sign-off | Tag equipment out of service and assign the work |
