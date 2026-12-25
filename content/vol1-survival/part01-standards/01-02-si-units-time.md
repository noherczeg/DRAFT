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

[STD-01] Write every measure in strict SI units.
Use mm, m, km, g, kg, L, s, K, °C, Pa, bar, N, N·m, J, W, kW, V, A, Ω, Hz, mol/L, and mg/kg.

> **Why This Rule Exists:** Unit-conversion and rounding errors can silently change dimensions and invalidate safety margins (NIST SP 811, 2008; NASA Mars Climate Orbiter Mishap Investigation Board, 1999).

[METHOD] Print the approved unit table beside every scale, counter, and test station.
Reject mixed units before work starts.

## Reconstructing the Units

Use local reference standards rather than memory.

| Quantity | SI reference | Shop check |
|---|---|---|
| Length | Metre rule from verified bar | Compare two independent rulers |
| Mass | Kilogram reference mass | Check balance zero and repeatability |
| Time | Stable oscillator or astronomical signal | Compare two clocks daily |
| Temperature | Fixed-reference instrument | Use a second instrument in a controlled check |

Mark the origin and date on every master reference.
Protect it from heat, impact, corrosion, and unauthorized adjustment.

## Preferred Numbers

[STD-02] Size hardware by R5, R10, or R20 series.
The series reduces tool inventory and incompatible intermediate sizes.

Use R20 when fine steps are required.
Use R10 for normal parts.
Use R5 for coarse infrastructure.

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

[STD-03] Write dates as YYYY-MM-DD.
Write clocks as 24-hour HH:MM:SS.
Record UTC only after a reliable regional time signal is established.

Use a local label for each regional timezone.
Never use a day-month or month-day calendar in technical logs.

Example format:

```text
2027-03-14 06:30:00 UTC
```

## Measurement Procedure

1. Zero the instrument.
2. Verify the unit display.
3. Inspect the reference before use.
4. Measure twice.
5. Record value and uncertainty.
6. Record date and operator.
7. Compare against the drawing tolerance.
8. Mark the item with the accepted value.

> **Why This Rule Exists:** Zeroing and a repeat measurement catch scale, calibration, and transcription faults.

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
  - Vernier or digital readout
  - Unit and date card
labels_exact:
  - "ZERO"
  - "REFERENCE"
  - "MEASURE"
  - "REPEAT"
  - "DATE"
```

## Clocks and Maintenance Calendars

[METHOD] Set all fixed clocks from one approved time source.
Set clocks on a public notice board, clinic, workshop, and public transport station.
Use a named person for daily offset checks.

Record maintenance at a fixed interval.
Split weekly, monthly, quarterly, and annual tasks into separate lists.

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

# Preventive Maintenance & Failure Modes

> **Why This Rule Exists:** Drift, damage, or mixed units invalidate every later measurement until the reference is checked.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Master length reference | Monthly | Visible damage or mismatch | Remove it from service and compare two independent checks |
| Balances and scales | Weekly | Zero drift or unstable result | Re-zero, verify with reference mass, then tag out if unstable |
| Public clocks | Daily | Offset exceeds the local log limit | Compare against the approved source and reset |
| Unit labels | Quarterly | Mixed-unit drawings or tools | Quarantine and correct the affected copies |
