---
id: "1.3"
title: "Practical Arithmetic, Geometry, First-Angle Drawings (Mandatory Projection Cone Symbol) & Land Surveying"
volume: 1
part: 1
version: "1.1"
scaffolding: false
tier: "village"
depends_on: ["1.1", "1.2"]
page_budget: 30
diagram_ratio_target: 0.41
fact_audit_status: "unverified"
fact_verified_by: []
---

# 1.3 Arithmetic, Drawings, and Surveying

## Drawing Basis

[STD-04] Use first-angle orthographic projection.
Print the projection cone symbol in every title block.

Place the front elevation above the plan.
Place the left-side view to the right of the front view.
Place the right-side view to the left of the front view.
Name each view for the side viewed.
Position that view on the opposite side of the front view after unfolding the projection planes.

> **Why This Rule Exists:** Mixing first-angle and third-angle layouts reverses view positions and can produce incorrectly machined or built parts.

```diagram-spec
id: fig-1-3-01
type: first-angle-cad
scale: 1:10
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Front elevation in upper-center view position
  - Plan directly below front elevation
  - Left-side view directly right of front elevation
  - Right-side view directly left of front elevation
  - Projection lines connecting related views
  - Title block
  - Projection cone symbol
labels_exact:
  - "RIGHT-SIDE VIEW"
  - "FRONT ELEVATION"
  - "LEFT-SIDE VIEW"
  - "PLAN BELOW FRONT"
  - "FIRST ANGLE"
  - "DIMENSIONS MM"
```

## Dimension Rules

[METHOD] Use dimension lines outside the object where practical.
Use mm for component dimensions and m for site dimensions.
Give overall and feature dimensions without requiring the maker to scale the drawing.

[METHOD] Mark tolerances on the feature or in the title block.
A tolerance states permitted variation in the part, not the measuring instrument's error.
State the unit in the title block and beside every critical limit.

> **Why This Rule Exists:** Without a stated tolerance and unit, two workshops can accept different parts from the same drawing.

## Practical Arithmetic and Geometry

[METHOD] Carry units through every calculation and round only the final result.
Have a second person independently derive results that control safety or load.
Check the result with an estimate before recording it.

Worked area example:

$$A = 2.5\,\text{m} \times 4\,\text{m} = 10\,\text{m}^2$$

Worked rectangular volume example:

$$V = 2.5\,\text{m} \times 4\,\text{m} \times 0.2\,\text{m} = 2\,\text{m}^3 = 2{,}000\,\text{L}$$

[FACT] For a right triangle, $a^2+b^2=c^2$, where $c$ is the hypotenuse.
<!-- source: Euclid, Elements, Book I, Proposition 47 -->

Worked diagonal example:

$$c=\sqrt{(3\,\text{m})^2+(4\,\text{m})^2}=5\,\text{m}$$

[FACT] Conversely, if $a^2+b^2=c^2$, the angle opposite $c$ is a right angle.
<!-- source: Euclid, Elements, Book I, Proposition 48 -->

[FACT] Similar triangles have equal corresponding angles and proportional corresponding sides.
<!-- source: Euclid, Elements, Book VI, Definition 1 and Proposition 4 -->

[METHOD] Use a 3–4–5 triangle to check a right angle.
From the corner, measure 3 m along one side and 4 m along the other.
Adjust the corner until the distance between those two marks measures 5 m within the recorded survey tolerance.

[METHOD] Use explicit dimensions for Part 1 exercises.
Apply the building grid in [2.4] to buildings only, not to unrelated objects.

## Surveying

[METHOD] Establish a fixed origin and two protected reference points.
Measure the baseline repeatedly and record its observed spread before laying out dependent points.
Protect reference points from traffic and construction.

Survey procedure:

1. Mark stations A and B with durable stakes.
2. Measure baseline AB and have a second person check its length independently.
3. At A, measure the horizontal angle between B and work point C.
4. At B, measure the horizontal angle between A and work point C.
5. Repeat both angles and record every reading with its unit.
6. Calculate C from the baseline length and the two angles.
7. Tape AC or BC and compare it with the calculated distance.
8. Investigate disagreement before moving any field stake.
9. Record the accepted coordinates, method, observed spread, and reviewer.

Agreement does not prove correctness when both observations share the same error.
Use a closed traverse returning to a known point when the layout requires area or boundary control.
Compare closure error with the preset limit.
Never force closure by silently adjusting measurements.

```diagram-spec
id: fig-1-3-02
type: schematic
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Baseline
  - Two survey stations
  - Work point
  - Repeated sight lines
  - Independent tape check
labels_exact:
  - "A"
  - "B"
  - "C"
  - "BASELINE"
  - "SIGHT"
```

## Site Checks

[METHOD] Record slope, drainage, boundaries, and visible flood evidence during the survey.
Do not approve a site from this survey alone; use the siting guidance in [2.5].

[METHOD] Survey a simple site twice using independent observations.
First lay out by taped distances.
Then verify [1.1] with intersecting sight lines.
Stop when the methods disagree beyond the preset comparison limit.

> **Why This Rule Exists:** Unresolved survey disagreement can place a permanent foundation or boundary in the wrong position.

## Scale and Reproduction

[METHOD] Use available archival paper for Part 1 working drawings.
Mark every drawing scale as the ratio of drawing length to corresponding object length.
State the unit system separately from the scale.

Draw cutout templates at 1:1 only when intended and include a 50 mm calibration [1.2] bar.
Verify the printed bar before cutting; do not scale dimensions from an unverified reproduction.
Adopt the standard paper sizes when the production procedure in [5.4] is in use.

```diagram-spec
id: fig-1-3-03
type: schematic
scale: 1:1
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Sheet border
  - Title block
  - Drawing scale ratio
  - Projection cone
  - Revision field
  - 50 mm calibration bar
labels_exact:
  - "50 mm CALIBRATION"
  - "SCALE"
  - "REVISION"
  - "FIRST ANGLE"
```

## Preventive Maintenance & Failure Modes

[METHOD] Recheck controls after impact, flooding, nearby excavation, or suspected disturbance, not only at calendar intervals.

> **Why This Rule Exists:** Periodic and event-triggered checks prevent displaced references from silently controlling later layouts.

| Component / Step | Interval and trigger | Failure Symptom | Corrective Action |
|---|---|---|---|
| Survey baseline | Monthly and after disturbance | Stake moved, obscured, or closure exceeds the preset limit | Suspend layout; independently restore and document the control |
| Drawing projection and scale | Before every issue | Mixed projection, wrong view position, or unverified reproduction | Reject the drawing; correct views and verify the calibration bar |
| Survey instrument | Before use and weekly | Repeated readings disagree beyond the recorded instrument limit | Remove from service and identify measurements requiring repetition |
| Control-point record | Monthly and at every handoff | Duplicate origin, missing evidence, or unexplained adjustment | Suspend dependent layout and reconcile the raw survey log |
