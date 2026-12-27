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

### Draw the Views

[METHOD] Use this order for every part.

1. Choose the front view that shows the main shape with the fewest hidden edges.
2. Draw light center lines first.
3. Draw the front view near the upper center of the sheet.
4. Project vertical lines down to place the plan.
5. Project horizontal lines right to place the left-side view.
6. Transfer depth from the plan with dividers, not by estimate.
7. Draw visible edges thick, hidden edges dashed, and center lines long-and-short dashed.
8. Add dimensions once, in the view that shows the feature best.
9. Add the title block, projection cone, scale, unit, and revision.
10. Ask another person to sketch the part from the drawing alone.

If the sketch is wrong, correct the drawing before anyone cuts material.

> **Why This Rule Exists:** The maker sees only the drawing, so a gap that is clear to the designer can still spoil the part.

| Title block field | Example |
|---|---|
| Drawing number and part name | V-014, Gate hinge |
| Unit and scale | mm, 1:10 |
| Projection | First-angle cone symbol |
| General tolerance | ±1 mm unless stated |
| Drawn, checked, and date | Two names, 2027-03-04 |
| Revision | B, hole moved from 40 to 45 mm |

## Dimension Rules

[METHOD] Use dimension lines outside the object where practical.
Use mm for component dimensions and m for site dimensions.
Give overall and feature dimensions without requiring the maker to scale the drawing.

[METHOD] Mark tolerances on the feature or in the title block.
A tolerance states permitted variation in the part, not the measuring instrument's error.
State the unit in the title block and beside every critical limit.

> **Why This Rule Exists:** Without a stated tolerance and unit, two workshops can accept different parts from the same drawing.

### Add Tolerances in a Chain

[METHOD] Add the full tolerance of every part when parts sit end to end.
Three blocks of 200 ±2 mm make a row of 600 ±6 mm.
Dimension critical positions from one fixed edge instead.

> **Why This Rule Exists:** Small allowed errors add up, and the last part may not fit even when every part passes.

## Practical Arithmetic and Geometry

[METHOD] Carry units through every calculation and round only the final result.
Have a second person independently derive results that control safety or load.
Check the result with an estimate before recording it.

### Fractions, Ratios, and Percentages

* Add fractions only after giving them the same denominator: $\frac{1}{4}+\frac{1}{8}=\frac{3}{8}$.
* Convert a fraction to a decimal by division: $3 \div 8 = 0.375$.
* Find a percentage by multiplying: 15% of 80 kg is $0.15 \times 80 = 12$ kg.
* Scale a mix by its total parts, not by one ingredient.

Worked mix of one part lime to three parts sand, for 200 kg total:

$$m_{lime}=\frac{1}{1+3} \times 200=50\ \text{kg} \qquad m_{sand}=\frac{3}{4} \times 200=150\ \text{kg}$$

State whether parts are by mass or by volume.

> **Why This Rule Exists:** The same ratio by mass and by volume gives two different mixes.

### Areas and Volumes

[FACT] Use these exact relations for ideal shapes.
<!-- source: Euclid, Elements, Books I and XII; Archimedes, On the Sphere and Cylinder -->

| Shape | Formula |
|---|---|
| Triangle area | $A=\frac{1}{2}bh$ |
| Trapezoid area | $A=\frac{1}{2}(a+b)h$ |
| Circle area | $A=\pi r^2$ |
| Circle circumference | $C=2\pi r$ |
| Cylinder volume | $V=\pi r^2h$ |
| Cone volume | $V=\frac{1}{3}\pi r^2h$ |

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

### Slope and Angle

Slope is rise divided by horizontal run.
A drain that falls 120 mm over 6 m slopes 20 mm per metre, or 2%.

$$\text{slope}=\frac{0.120\ \text{m}}{6\ \text{m}}=0.02=2\%$$

[FACT] In a right triangle, sine is opposite over hypotenuse and cosine is adjacent over hypotenuse.
Tangent is opposite over adjacent.
<!-- source: Standard trigonometric definitions, ISO 80000-2 -->

| Angle | Sine | Cosine | Tangent |
|---:|---:|---:|---:|
| 15° | 0.259 | 0.966 | 0.268 |
| 30° | 0.500 | 0.866 | 0.577 |
| 45° | 0.707 | 0.707 | 1.000 |
| 60° | 0.866 | 0.500 | 1.732 |
| 75° | 0.966 | 0.259 | 3.732 |

Worked height: stand 20 m from a tree, with the top at 30° above eye level.
With eyes 1.6 m above level ground:

$$h=20 \times 0.577+1.6=13.1\ \text{m}$$

## Surveying

### Make Basic Instruments

| Instrument | Local construction | Check before use |
|---|---|---|
| Measuring chain | Metal links or waxed cord with marks each 1 m | Compare with the reference rule [1.2] under steady tension |
| Plumb line | Dense pointed weight on thin cord | Confirm that it hangs free and still |
| Water level | Clear tubes joined by a water-filled hose | Hold both ends together; water must match |
| A-frame level | Two equal legs, crossbar, and plumb line | Reverse it; the line must cross the same mark |
| Angle board | Flat board with degree circle and sighting arm | Sum of angles around a point must equal 360° |

Remove every air bubble from a water level.
Do not trust cord length after it becomes wet.

> **Why This Rule Exists:** An instrument error repeats in every reading and stays hidden until an independent check.

### Fix Position by Intersection

[METHOD] Establish a fixed origin and two protected reference points.
Measure the baseline repeatedly and record its observed spread before laying out dependent points.
Protect reference points from traffic and construction.

[METHOD] Follow this survey procedure.

1. Mark stations A and B with durable stakes.
2. Measure baseline AB and have a second person check its length independently.
3. At A, measure the horizontal angle between B and work point C.
4. At B, measure the horizontal angle between A and work point C.
5. Repeat both angles and record every reading with its unit.
6. Calculate C from the baseline length and the two angles.
7. Tape AC or BC and compare it with the calculated distance.
8. Investigate disagreement before moving any field stake.
9. Record the accepted coordinates, method, observed spread, and reviewer.

[FACT] In any flat triangle, the angles total 180° and $\frac{a}{\sin A}=\frac{b}{\sin B}=\frac{c}{\sin C}$.
<!-- source: Euclid, Elements, Book I, Proposition 32; standard law of sines -->

Worked intersection: baseline AB is 100 m, angle A is 60°, and angle B is 45°.
Angle C is therefore $180-60-45=75$°.

$$AC=\frac{100 \times \sin 45°}{\sin 75°}=73.2\ \text{m} \qquad BC=\frac{100 \times \sin 60°}{\sin 75°}=89.7\ \text{m}$$

Keep angle C between 30° and 150°.

> **Why This Rule Exists:** When sight lines cross at a narrow angle, a tiny angle error moves the point a long way.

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

### Close a Traverse

A closed traverse starts and ends on the same point.
The remaining gap shows the combined error.

Worked closure: a 250 m loop ends 0.03 m east and 0.04 m north of its start.

$$e=\sqrt{0.03^2+0.04^2}=0.05\ \text{m} \qquad \frac{0.05}{250}=0.0002$$

[METHOD] Start with an allowed closure of 0.001 of the loop length for village plots.
The example passes because 0.0002 is smaller.
Repeat the survey when the loop fails.

> **Why This Rule Exists:** A loop that does not close proves that at least one measurement is wrong.

### Find Land Area

[FACT] For corners listed in order, a plot has area $A=\frac{1}{2}\left|\sum(x_iy_{i+1}-x_{i+1}y_i)\right|$.
<!-- source: Gauss area formula for simple polygons -->

Worked plot with corners (0, 0), (40, 0), (50, 30), and (0, 30) in metres:

$$A=\frac{1}{2}\left|0+1{,}200+1{,}500+0\right|=1{,}350\ \text{m}^2$$

Check by dividing the plot into a rectangle and a triangle.
The rectangle is 1,200 m² and the triangle is 150 m², so the answer agrees.

### Transfer Heights by Levelling

[METHOD] Use this procedure for drains, foundations, and flood levels.

1. Choose a permanent benchmark on rock or a massive foundation.
2. Give it a recorded height, such as 50.00 m.
3. Set the level about midway between the benchmark and the next point.
4. Read a vertical staff on the benchmark; call this the backsight.
5. Add the backsight to the benchmark height to find the sight-line height.
6. Read the staff on the next point; call this the foresight.
7. Subtract the foresight from the sight-line height.
8. Move the instrument and continue until every point is measured.
9. Level back to the starting benchmark.
10. Repeat the work if the return height differs by more than 10 mm over 100 m.

Worked flood mark used in [2.5]:

| Reading | Calculation | Height |
|---|---|---:|
| Benchmark | Given | 50.00 m |
| Backsight 1.20 m | 50.00 + 1.20 | 51.20 m sight line |
| Foresight 3.00 m | 51.20 − 3.00 | 48.20 m flood mark |

> **Why This Rule Exists:** Equal sight distances cancel a tilted sight line, and the return run exposes misread numbers.

```diagram-spec
id: fig-1-3-04
type: schematic
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Benchmark with vertical staff
  - Level instrument midway between two staffs
  - Horizontal sight line
  - Flood mark with vertical staff
  - Return levelling route
labels_exact:
  - "BENCHMARK 50.00 m"
  - "BACKSIGHT 1.20 m"
  - "SIGHT LINE 51.20 m"
  - "FORESIGHT 3.00 m"
  - "FLOOD MARK 48.20 m"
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

### Read a Scale

At 1:10, a 25 mm line represents 250 mm.
At 1:500, the same line represents 12.5 m.

$$\text{object length}=\text{drawing length} \times \text{scale number}$$

Use scale readings for planning only.
Build from written dimensions.

> **Why This Rule Exists:** Paper swells, shrinks, and stretches, but a written number does not.

### Control Revisions

[METHOD] Keep one current drawing at each workplace.

1. Write the change, reason, date, and next revision letter.
2. Obtain a new check and signature.
3. Collect every old copy before issuing the new one.
4. Mark one old copy "SUPERSEDED" and archive it.
5. Tag parts made from the old revision until someone reviews them.

## Preventive Maintenance & Failure Modes

[METHOD] Recheck controls after impact, flooding, nearby excavation, or suspected disturbance, not only at calendar intervals.

> **Why This Rule Exists:** Periodic and event-triggered checks prevent displaced references from silently controlling later layouts.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Survey baseline | Monthly and after disturbance | Stake moved, obscured, or closure exceeds the preset limit | Suspend layout; independently restore and document the control |
| Drawing projection and scale | Before every issue | Mixed projection, wrong view position, or unverified reproduction | Reject the drawing; correct views and verify the calibration bar |
| Survey instrument | Before use and weekly | Repeated readings disagree beyond the recorded instrument limit | Remove from service and identify measurements requiring repetition |
| Control-point record | Monthly and at every handoff | Duplicate origin, missing evidence, or unexplained adjustment | Suspend dependent layout and reconcile the raw survey log |
