---
id: "1.2"
title: "Reconstructing Strict SI Units from Nature, Preferred Numbers & ISO 8601 Time"
volume: 1
part: 1
version: "1.1"
scaffolding: false
tier: "village"
depends_on: ["1.1"]
page_budget: 25
diagram_ratio_target: 0.41
fact_audit_status: "unverified"
fact_verified_by: []
---

# 1.2 Strict SI Units and Time

## Rules

[STD-01] Use only the units in this table.
Do not mix unit systems or invent unit symbols.

| Quantity | Approved units |
|---|---|
| Length | mm, m, km |
| Mass | g, kg |
| Volume | L |
| Time interval | s |
| Temperature | K, °C |
| Force and torque | N, N·m |
| Pressure | Pa, bar |
| Energy and power | J, W, kW |
| Electrical | V, A, Ω |
| Frequency | Hz |
| Concentration | mol/L |
| Dose per body mass | mg/kg |

Form area and volume units from the listed length units, such as m² and m³.

[FACT] The litre is not an SI unit but is accepted for use with the SI; 1 L = 0.001 m³.
A temperature difference has the same numerical value in K and °C.
<!-- source: BIPM, The International System of Units, 9th edition, Section 2.3 and Table 8 -->

[FACT] The bar is not an SI unit; 1 bar = 100,000 Pa exactly.
<!-- source: NIST SP 811, Guide for the Use of the International System of Units, Appendix B -->

[STD-01] The litre and bar are approved project exceptions, not SI units.

> **Why This Rule Exists:** Unit-conversion and rounding errors can change dimensions and invalidate safety margins.

[METHOD] Print the approved unit table beside every scale, counter, and test station.
Reject mixed units before work starts.

## Realizing the Units Locally

[FACT] Modern SI units are defined by fixed constants, not by village artifacts or astronomical observations.
<!-- source: BIPM, The International System of Units, 9th edition, Chapter 2 -->

[METHOD] Treat local references as working standards with known limits.
Do not claim that a local artifact defines a unit exactly.
Compare independent references and record their disagreement.

[FACT] Calibration establishes a relation between reference values and instrument indications, including their uncertainties.
Adjustment changes the instrument; it is a separate operation.
<!-- source: JCGM 200:2012, International vocabulary of metrology, concepts 2.39 and 3.11 -->

[METHOD] Establish metrological traceability through documented calibrations when suitable references become available.

| Quantity | Volume I working reference | Required check and limitation |
|---|---|---|
| Length | Stable graduated rule | Compare two rules in both orientations; record wear and disagreement |
| Mass | Sealed, marked reference mass | Use balance substitution; protect from moisture, wear, and contamination |
| Time interval | Stable pendulum or water clock | Compare two independent clocks; record rate drift and resolution |
| Temperature difference | Two stable liquid-expansion indicators in one comparison bath | Compare indications under identical conditions; do not claim absolute temperature or an exact kelvin realization |

Mark the source, identifier, and date on every working reference.
Protect it from heat, impact, corrosion, and unauthorized adjustment.
Record repeatability separately from reference disagreement and known systematic effects.
Call the result an observed spread or comparison limit, not a complete measurement uncertainty evaluation.

## Preferred Numbers

[FACT] Renard series are rounded geometric progressions, not arithmetic progressions.
For R5, R10, and R20, adjacent theoretical values have ratios $10^{1/5}$, $10^{1/10}$, and $10^{1/20}$.
Each series spans a factor of 10 before repeating at a new decimal magnitude.
<!-- source: ISO 3, Preferred numbers — Series of preferred numbers -->

[STD-02] Choose stock from the applicable R5, R10, or R20 series.
Record the series and decimal magnitude on the drawing; "R10" alone does not specify a size.

| Series | Approximate ratio | Values from 1 to 10 |
|---|---:|---|
| R5 | 1.58 | 1, 1.6, 2.5, 4, 6.3, 10 |
| R10 | 1.26 | 1, 1.25, 1.6, 2, 2.5, 3.15, 4, 5, 6.3, 8, 10 |
| R20 | 1.12 | 1, 1.12, 1.25, 1.4, 1.6, 1.8, 2, 2.24, 2.5, 2.8, 3.15, 3.55, 4, 4.5, 5, 5.6, 6.3, 7.1, 8, 9, 10 |

[METHOD] Select the coarsest series that meets function, availability, and tolerance [1.3].
When a product standard lists exact sizes, use that list instead of selecting from a series.
Use R20 only when closer steps are required; finer series increase stock variety.
Do not replace a specified preferred value with a nearby arithmetically rounded value.
For example, 3.15 belongs to R10 in the 1–10 decade; 3.3 does not.

```diagram-spec
id: fig-1-2-01
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Function required
  - Series choice
  - Preferred size
  - Stock check
  - Drawing
labels_exact:
  - "R5"
  - "R10"
  - "R20"
  - "VERIFY STOCK"
```

## ISO 8601 Time

[STD-03] Write dates as YYYY-MM-DD and clocks as 24-hour HH:MM:SS.
Use an explicit offset when comparing records across time zones.
Use UTC only when the time source can actually provide it.

[FACT] ISO calendar dates identify days; they do not by themselves establish a synchronized clock or UTC.
<!-- source: ISO 8601-1, Date and time — Representations for information interchange -->

[METHOD] Before synchronized time signals exist, record an ISO local date and time followed by a separate clock identifier.
Do not label a local reading UTC merely by appending "UTC."
Never use an ambiguous numeric day-month or month-day format in technical logs.
Keep the clock identifier outside the ISO timestamp because it is local metadata, not a UTC designator or numeric offset.

Example fields for a local record before UTC synchronization:

| Field | Example |
|---|---|
| Local timestamp | 2027-03-14T06:30:00 |
| Clock identifier | LOCAL-CLOCK-A |
| UTC status | NOT SYNCHRONIZED |

## Measurement Procedure

1. Inspect the instrument and reference for damage.
2. Verify [1.1] the unit and instrument resolution.
3. Zero or otherwise establish the instrument baseline when applicable.
4. Check the instrument against the working reference.
5. Measure the item and repeat under comparable conditions.
6. Record every reading, unit, date, operator, and reference identifier.
7. Report observed spread separately from reference disagreement and known systematic effects.
8. Compare the result and documented measurement limitations with the drawing requirement.
9. Accept, rework, or quarantine the item; never mark an unchecked value as accepted.

> **Why This Rule Exists:** Repeat readings reveal precision problems, while reference checks expose limitations that repetition alone can hide.

[FACT] Zero adjustment makes a measuring system provide a null indication for a zero quantity value.
It does not by itself correct scale error, wear, or every systematic effect.
<!-- source: JCGM 200:2012, International vocabulary of metrology, concept 3.12 -->

```diagram-spec
id: fig-1-2-02
type: schematic
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Scale
  - Reference bar
  - Workpiece
  - Graduated mechanical scale
  - Unit and date card
labels_exact:
  - "ZERO"
  - "REFERENCE"
  - "MEASURE"
  - "REPEAT"
  - "DATE"
```

## Clocks and Maintenance Calendars

[METHOD] Set shared clocks from one approved local time source.
Compare independent clocks and record their offsets rather than assuming perfect synchrony.
Assign a named person to perform the offset checks.

[METHOD] Record maintenance at an approved interval based on equipment requirements or local evidence.
Separate tasks by interval and trigger.
Do not present provisional calendar intervals as physical laws.

```diagram-spec
id: fig-1-2-03
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Calendar issue
  - Due task
  - Assigned worker
  - Work record
  - Audit
labels_exact:
  - "DATE"
  - "TASK"
  - "DO"
  - "SIGN"
  - "AUDIT"
```

## Preventive Maintenance & Failure Modes

[METHOD] Treat these intervals as provisional local starting points, not universal SI requirements.
Set each clock-check limit from the largest offset the coordinated task can tolerate and record the observed offset.

> **Why This Rule Exists:** Regular reference checks limit the period during which undetected drift can affect measurements.

| Component / Step | Interval and trigger | Failure Symptom | Corrective Action |
|---|---|---|---|
| Working length reference | Monthly and after impact or suspected wear | Damage, corrosion, or disagreement between references | Remove from service; identify affected measurements and compare independent references |
| Balances and scales | Before use and weekly | Zero drift, poor repeatability, or reference disagreement | Stop use; clean and inspect, then verify with the reference mass |
| Public clocks | Daily | Offset exceeds the recorded coordination limit | Compare independent sources, correct the clock, and annotate affected records |
| Unit labels | Monthly and before issuing a drawing | Mixed units or ambiguous symbols | Quarantine affected work and correct every copy |
