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

[METHOD] Use one visual language before local dialect becomes a repair bottleneck.
Teach shape, color, texture, direction, and action with the same signs in every workshop.

Build the visual dictionary in a public reference room.
Keep paper, chalk, and painted workshop copies in agreement.

## Core Symbols

Use these categories for all village signs:

| Category | Required visual rule | Reading direction |
|---|---|---|
| Safe | Green band, circle, smooth outline | Read first |
| Warning | Yellow border, triangle, raised border | Read before action |
| Stop/Lockout | Red band, octagon, crossed bar | Read before energy release |
| Mandatory | Blue field, circle, fixed arrow | Read during task |
| Information | White field, square, line icon | Read for context |

[STD-09] Distinguish potable water, wastewater, fuel, steam, and chemical pipes.
Use the pipe codes in [2.2]; keep the color and texture samples in the public reference board.

```diagram-spec
id: fig-1-1-01
type: schematic
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Two-sided public reference board
  - Shape-coded action symbols
  - Pipe color and texture samples
labels_exact:
  - "SAFE"
  - "WARNING"
  - "STOP"
  - "MANDATORY"
  - "POTABLE"
  - "WASTEWATER"
  - "FUEL"
  - "STEAM"
  - "CHEMICAL"
```

## Core Vocabulary

Define a term only once.
Link later uses to that definition.

[METHOD] Print a term card with four fields: term, spoken explanation, drawing, and required action.
Approve new terms through a two-person workshop review.

Use these first-use conventions:

1. Use a concrete noun.
2. Add a measurable limit.
3. Replace pronouns with named parts.
4. Use "lock out" for isolation.
5. Use "verify" only after a check.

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
| Watch | Name parts and hazards | Accuracy of observation |
| Assist | Perform prepared steps | Two-person confirmation |
| Perform | Complete a task under supervision | Independent inspection |
| Teach | Explain the drawing and limits | Learner demonstration |

[METHOD] Rotate each learner through separate station, inspection, and documentation roles.
Never allow one person to teach and certify the same work.

## Lesson Procedure

1. State the task and hard stop.
2. Point to each relevant symbol.
3. Demonstrate the full action slowly.
4. Ask the learner to narrate the steps.
5. Let the learner perform under supervision.
6. Compare the result to the drawing.
7. Record the pass or failure.
8. Log the lesson in the workshop record.

> **Why This Rule Exists:** Separate demonstration, performance, and certification prevents hidden skill loss.

## Communication Checks

[METHOD] Reserve independent two-person checks for high-consequence steps.
Have the second person read or derive the value before seeing the first person's result.
Avoid routine checks that create fatigue and rubber-stamp behavior.
(Swain & Guttmann, 1983; ISMP Canada, 2005; ISMP, 2015.)

Use a closed-loop phrase:

* Sender states the instruction.
* Receiver repeats it.
* Sender confirms or corrects it.

Apply this rule to valve positions, electrical isolation, lifting loads, and medical handoffs.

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

# Preventive Maintenance & Failure Modes

> **Why This Rule Exists:** Visible signs and signed records prevent skill, inspection, and hazard information from disappearing as workers rotate.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Reference-room dictionary | Monthly | Cards conflict or terms change | Reconcile against workshop copies |
| Pipe and safety signs | Monthly | Fading, peeling, wrong symbol | Repaint or replace the sign |
| Apprenticeship record | Weekly | Missing trainer sign-off | Suspend independent work until recheck |
| Closed-loop drill | Weekly | Receiver omits key limit | Repeat the drill and retrain |
