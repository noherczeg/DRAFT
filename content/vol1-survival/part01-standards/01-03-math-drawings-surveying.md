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

Place the plan above the elevation.
Place the left view to the right of the front view.
Add dimensions outside the object outline.

```diagram-spec
id: fig-1-3-01
type: first-angle-cad
scale: 1:10
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Front view
  - Plan view
  - Left side view
  - Title block
  - Projection cone symbol
labels_exact:
  - "FRONT"
  - "PLAN"
  - "LEFT"
  - "FIRST ANGLE"
  - "DIMENSIONS MM"
```

## Dimension Rules

Use dimension lines outside the object.
Use mm for all small dimensions.
Use m for site and building dimensions.
Give an overall dimension and enough detail for fabrication.

[FACT] Orthographic views must not be mirrored relative to the first-angle layout.
<!-- source: Primary Reference: STD-04 -->

Mark tolerances in the title block or on the feature.
Write the unit once in the title block and repeat it beside every critical limit.

## Practical Arithmetic

Use ratios before decimals.
Keep a written calculation trace.
Have a second person check any result that controls safety or load.

Worked checks:

* Convert drawings only once.
* Carry units through each line.
* Round only at the final result.
* Retain enough significant digits for inspection.

[METHOD] Use the 100 mm modular grid for village buildings.
Apply [STD-07] only after the 100 mm (1M) grid is adopted in [2.4].

## Surveying

Establish a fixed origin and two reference points.
Mark control points out of normal traffic.
Use a third point to close the triangle.

Survey procedure:

1. Establish a known baseline.
2. Mark both ends with durable stakes.
3. Sight the work point.
4. Record distance and angle.
5. Repeat from the second station.
6. Compare both plots.
7. Correct the control, not the field stakes.
8. Mark the accepted coordinates.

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
  - Floodplain reference
labels_exact:
  - "A"
  - "B"
  - "C"
  - "BASELINE"
  - "SIGHT"
```

## Site Checks

Check slope, drainage, property boundaries, and flood risk before cutting foundations.
Use the separate floodplain and zoning guidance in [2.5] before site approval.

[METHOD] Survey a simple site twice.
First lay out by taped distances.
Then verify with a crossed sight line.
Stop when the methods disagree.

> **Why This Rule Exists:** Unresolved survey disagreement can move a foundation or boundary beyond repair.

## Scale and Paper

[STD-06] Use ISO A-series archival paper.
Preserve the 1:√2 aspect ratio.
Keep A4 at 210x297 mm, A3 at 297x420 mm, and A5 at 148x210 mm.

Draw cutout templates at true 1:1 only when intended.
Mark every other scale in the title block.

```diagram-spec
id: fig-1-3-03
type: schematic
scale: 1:1
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - A4 border
  - Title block
  - Drawing scale
  - Projection cone
  - Revision field
labels_exact:
  - "A4 210x297 mm"
  - "SCALE"
  - "REVISION"
  - "FIRST ANGLE"
```

# Preventive Maintenance & Failure Modes

> **Why This Rule Exists:** Survey and drawing errors become permanent foundations, mismatched parts, or boundary disputes if left unchecked.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Survey baseline | Monthly | Stake moved or obscured | Restore from the two fixed control points |
| Drawing scale | Before issue | Mixed units or wrong scale | Reject and redraw the title block and dimensions |
| Survey instrument | Weekly | Drift or unstable sight | Recheck baseline; remove instrument if drift repeats |
| Control-point record | Quarterly | Duplicate or missing origin | Suspend layout and reconcile the survey log |
