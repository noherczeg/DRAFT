---
id: "1.1"
title: "Universal Visual Dictionary, Core Vocabulary & Apprenticeship/Pedagogy Frameworks"
volume: 1
part: 1
version: "1.1"
scaffolding: false
tier: "village"
depends_on: []
page_budget: 25
diagram_ratio_target: 0.41
fact_audit_status: "unverified"
fact_verified_by: []
---

# 1.1 Universal Visual Dictionary

## Purpose

[METHOD] Establish one controlled visual vocabulary before local variants become repair bottlenecks.
Teach shape, color, texture, direction, and action with consistent signs.

Build the visual dictionary in a public reference room.
Keep paper, chalk, and painted workshop copies in agreement.

## Core Symbols

[METHOD] Use shape, color, and texture together so one faded cue cannot change the meaning.
The following village signs are provisional; they do not replace the locked pipe codes in [2.2] or road signs in [5.1].
Give each meaning its own shape so it survives complete color loss.

| Meaning | Color | Shape | Raised cue | Required action |
|---|---|---|---|---|
| Safe condition | Green | Square | Check mark | Read the stated condition; do not infer approval |
| Warning | Yellow | Triangle, point up | Border | Pause and read the hazard before action |
| Stop | Red | Octagon | Crossed bar | Do not operate or release energy |
| Mandatory action | Blue | Circle | Arrow | Perform the stated action |
| Information | White | Wide rectangle | Single horizontal line | Read for context; no action is required |

A stop sign gives an instruction; it does not lock out equipment.
These colors classify signs, not pipe contents.
Teach pipe colors and textures only from [2.2].

```diagram-spec
id: fig-1-1-01
type: schematic
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Two-sided public reference board
  - Shape-coded action symbols
  - Color samples paired with shapes
  - Texture samples paired with shapes
labels_exact:
  - "SAFE CONDITION"
  - "WARNING"
  - "STOP"
  - "MANDATORY ACTION"
  - "INFORMATION"
```

## Core Vocabulary

[METHOD] Give each specialist term one controlled meaning and one defining section.
Use the controlled glossary; do not create competing local definitions.
Link the first use in each subsection to its defining section.

Print a term card with these fields: term, plain-language meaning, drawing, distinguishing example, counter-example, and required action.
Approve new terms through a two-person workshop review.
Record synonyms and ambiguous terms instead of silently reusing them.

| Term | Defined in | Controlled meaning | Common misuse to reject |
|---|---|---|---|
| Verify | [1.1] | Compare observed evidence with a stated requirement | Assuming a task is correct because it was completed |
| Lock out | [1.1] | Isolate energy sources and physically prevent operation until an authorized release | Switching off a control without preventing restart |
| Calibration | [1.2] | Establishing a relation between reference values and indications, including their uncertainties | Adjusting an instrument until readings merely look plausible |
| Tolerance | [1.3] | Permitted variation from a specified dimension or value | The measuring instrument's error |
| Accuracy | [1.5] | Closeness of agreement between a measured value and a true quantity value | Calling repeated agreement accuracy |
| Precision | [1.5] | Closeness of agreement among replicate indications | Treating consistent readings as proof of correctness |

[METHOD] Test each card with a learner who has not seen the lesson.
Ask the learner to identify the meaning, select the correct action, and reject the counter-example.
Revise the card when different readers draw different conclusions.

```diagram-spec
id: fig-1-1-02
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Term observed
  - Drawing test
  - Worker comprehension check
  - Dictionary approval
  - Archive copy
labels_exact:
  - "OBSERVE"
  - "DRAW"
  - "TEST"
  - "APPROVE"
  - "ARCHIVE"
```

## Apprenticeship

Use a four-stage progression:

| Stage | Apprentice action | Trainer check |
|---|---|---|
| Watch | Name parts and hazards | Each part and hazard named correctly |
| Assist | Perform prepared steps | Trainer confirms each step before the next |
| Perform | Complete a task under supervision | Independent inspection |
| Teach | Explain the drawing and limits | Learner demonstration |

[METHOD] Rotate each learner through separate station, inspection, and documentation roles.
The trainer may demonstrate and supervise practice.
Assign a different qualified assessor to assess and certify the learner.
Never allow anyone to certify a learner they trained or work they performed.

## Lesson Procedure

1. State the task and hard stop.
2. Point to each relevant symbol.
3. Demonstrate the full action slowly.
4. Ask the learner to narrate the steps.
5. Let the learner perform under supervision.
6. Compare the result to the drawing.
7. Record the pass or failure.
8. Log the lesson in the workshop record.

> **Why This Rule Exists:** An assessor who did not train the learner can see skill gaps the trainer has come to overlook.

## Communication Checks

[METHOD] Reserve independent double checks [1.5] for defined high-consequence steps.
Have the second person derive or read the value before seeing the first person's result.
Avoid routine duplication that creates fatigue and rubber-stamp behavior.

Use closed-loop communication for instructions:

* Sender states the instruction and its limit.
* Receiver repeats both.
* Sender confirms or corrects the readback.
* Receiver acts, then reports the observed result.

Closed-loop readback does not replace an independent physical check.
Use the appropriate later trade procedure for valves, electrical isolation, lifting, or medical handoffs.

```diagram-spec
id: fig-1-1-03
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Sender
  - Receiver
  - Repeated instruction
  - Confirmation loop
labels_exact:
  - "SEND"
  - "REPEAT"
  - "CONFIRM"
  - "ACT"
```

## Preventive Maintenance & Failure Modes

[METHOD] Use these provisional intervals until local condition and usage records support a reviewed revision.
Inspect after damage or conflicting reports even when the next scheduled interval has not arrived.

> **Why This Rule Exists:** Regular checks limit the time conflicting terms, damaged signs, or missing sign-offs can guide work.

| Component / Step | Interval and trigger | Failure Symptom | Corrective Action |
|---|---|---|---|
| Reference-room dictionary | Monthly and after any proposed term change | Cards conflict or meanings change | Quarantine conflicting cards; reconcile against the controlled glossary |
| Safety signs | Monthly and after fading, impact, or alteration | Missing cue, wrong symbol, or ambiguous meaning | Stop affected work; restore all required cues and verify with a reader |
| Apprenticeship record | Before independent work and weekly during training | Missing assessor sign-off, or assessor also trained the learner or performed the work | Suspend independent work until a qualified independent assessor rechecks |
| Closed-loop drill | Weekly and after a communication failure | Receiver omits a key limit or copies without understanding | Repeat with independent readback and retrain |
