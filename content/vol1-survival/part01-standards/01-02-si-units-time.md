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
Form rate and concentration units by combining listed units, such as L/s and mg/L.
Write plane angles in degrees (°).
Use the prefixes m for one-thousandth, k for one thousand, and M for one million.
Examples are mg, mL, kJ, and MJ.
Write minutes, hours, and days in words or as min, h, and day for schedules and flow rates.

[FACT] The litre is not an SI unit but is accepted for use with it.
One litre is 0.001 m³.
A temperature difference has the same numerical value in K and °C.
<!-- source: BIPM, The International System of Units, 9th edition, Section 2.3 and Table 8 -->

[FACT] The bar is not an SI unit; 1 bar = 100,000 Pa exactly.
<!-- source: NIST SP 811, Guide for the Use of the International System of Units, Appendix B -->

[STD-01] The litre and bar are approved project exceptions, not SI units.

> **Why This Rule Exists:** Unit-conversion and rounding errors can change dimensions and invalidate safety margins.

[METHOD] Print the approved unit table beside every scale, counter, and test station.
Reject mixed units before work starts.

### Convert Without Losing the Unit

[METHOD] Multiply by a ratio equal to one, and cancel units on paper.

$$2.5\ \text{m} \times \frac{1{,}000\ \text{mm}}{1\ \text{m}} = 2{,}500\ \text{mm}$$

$$0.3\ \text{m}^3\text{/h} \times \frac{1{,}000\ \text{L}}{1\ \text{m}^3} \times \frac{1\ \text{h}}{3{,}600\ \text{s}} = 0.083\ \text{L/s}$$

Square the length ratio for area, and cube it for volume.
One m² is therefore 1,000,000 mm², not 1,000 mm².

> **Why This Rule Exists:** A missed square or cube gives an answer wrong by a factor of 1,000 or more.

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
| Time interval | Pendulum timed against a star | Compare two independent clocks; record rate drift and resolution |
| Length | Rule divided from a seconds pendulum | Compare two rules in both orientations; record wear and disagreement |
| Mass | Sealed mass matched to 1 L of cold pure water | Use balance substitution; protect from moisture, wear, and contamination |
| Temperature | Liquid thermometer marked at ice and steam points | Record air pressure or elevation; check both points yearly |

Mark the source, identifier, and date on every working reference.
Protect it from heat, impact, corrosion, and unauthorized adjustment.
Record repeatability separately from reference disagreement and known systematic effects.
Call the result an observed spread or comparison limit, not a complete measurement uncertainty evaluation.

### Use Surviving References First

[METHOD] Collect good modern rulers, masses, thermometers, and clocks before rebuilding any unit.
Compare at least three from different makers.
Keep the two that agree most closely as locked references.
Make working copies for daily use.
Use the procedures below only when references are missing or in dispute.

> **Why This Rule Exists:** A surviving machine-made ruler is far more accurate than a first village reconstruction.

## Rebuild the Units from Nature

Work in this order: time, length, volume, mass, then temperature.
Each step uses the result before it.
An error in time therefore passes into every later unit.

```diagram-spec
id: fig-1-2-04
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Star transit timed over one night
  - Pendulum adjusted to one second per swing
  - One-metre rule divided from pendulum length
  - One-litre cube made from the rule
  - One-kilogram mass matched to cold water
  - Thermometer marked at ice and steam points
labels_exact:
  - "TIME"
  - "LENGTH"
  - "VOLUME"
  - "MASS"
  - "TEMPERATURE"
```

### Step 1: Recover the Second

[FACT] A star returns to the same sighting line after about 86,164 s.
The mean solar day is 86,400 s.
<!-- source: IERS, Useful Constants, mean sidereal day; US Naval Observatory -->

[METHOD] Use a star, not the Sun, because solar noon shifts through the year.

1. Fix two vertical plumb lines about 3 m apart on a north–south line.
2. Hang a small dense weight on a thin, non-stretch cord about 1 m long.
3. Swing it no more than 50 mm to each side.
4. Sight along both plumb lines and start counting when a bright star passes behind them.
5. Count each pass in either direction as one swing.
6. Use two counting teams, and restart the swing gently when it weakens.
7. Stop when the same star passes behind the lines on the next night.
8. Divide 86,164 s by the number of swings.
9. Shorten the cord if the result exceeds 1 s; lengthen it if below 1 s.
10. Repeat until three nights agree within 20 s.

Counting all night is hard work.
Time a slower water clock with the pendulum, and let it bridge gaps in counting.
Record each bridge as an added source of error.

> **Why This Rule Exists:** A missed hour of counting looks exactly like a wrong pendulum length.

### Step 2: Recover the Metre

[FACT] For small swings, a simple pendulum has period $T=2\pi\sqrt{L/g}$.
Here $T$ covers one full swing out and back.
<!-- source: Huygens, Horologium Oscillatorium; standard classical mechanics -->

A pendulum that passes once per second has $T=2$ s.
Using $g=9.81$ m/s²:

$$L=\frac{gT^2}{4\pi^2}=\frac{9.81 \times 2^2}{4\pi^2}=0.994\ \text{m}$$

Measure $L$ from the pivot to the center of the weight.
The metre is longer than this length by about 6 mm.

[FACT] Gravity at sea level varies from about 9.780 m/s² at the equator to 9.832 m/s² at the poles.
<!-- source: WGS 84 normal gravity formula, NGA.STND.0036 -->

| Latitude | $g$ | Length of seconds pendulum |
|---:|---:|---:|
| 0° | 9.780 m/s² | 990.9 mm |
| 30° | 9.793 m/s² | 992.2 mm |
| 45° | 9.806 m/s² | 993.6 mm |
| 60° | 9.819 m/s² | 994.9 mm |

[METHOD] Choose the row nearest your latitude and record that choice.

1. Mark the pendulum length on a straight, seasoned hardwood bar.
2. Divide 1,000 mm by the table length to find the scale factor.
3. Extend the mark by that factor using similar triangles [1.3].
4. Mark the metre with two fine knife lines.
5. Divide it into 10, then 100, then 1,000 parts with similar triangles.
6. Copy the metre onto two more bars and compare all three.

A timing error of 0.1% causes a length error of 0.2%, or 2 mm per metre.
That accuracy suits buildings and drains, but not machine fits.
Improve it with the metrology methods in [7.2].

> **Why This Rule Exists:** Length depends on the square of time, so every timing error doubles.

### Step 3: Recover the Litre and Kilogram

[FACT] Pure water at 4 °C has a density of about 0.99997 kg/L at normal air pressure.
At 20 °C its density is about 0.9982 kg/L.
<!-- source: CRC Handbook of Chemistry and Physics, Standard Density of Water -->

[METHOD] Use boiled, cooled rainwater or distilled water.

1. Build a watertight box with internal sides of 100 mm.
2. Measure each side in three places and record the average.
3. Hang the empty box from one arm of a balance.
4. Balance it exactly with sand on the other arm.
5. Fill the box level with water near 4 °C, without bubbles.
6. Add clean metal or dense stone to the other arm until it balances.
7. Swap the two sides and repeat; average the results if they differ.
8. That added material has a mass of about 1 kg.
9. Seal it, mark it, and make two copies.

Each 1 mm error on one side changes the volume by about 1%.
Average several boxes when possible.

### Weigh with an Uneven Balance

[METHOD] Use substitution so unequal arms do not matter.

1. Place the unknown item on the left pan.
2. Balance it with sand on the right pan.
3. Remove the item, and leave the sand in place.
4. Add reference masses to the left pan until it balances again.
5. The reference total equals the unknown mass.

Make 500 g by splitting 1 kg of sand into two parts that balance after swapping pans.
Repeat the halving, and combine pieces for other values.

> **Why This Rule Exists:** Both loads sit on the same arm, so any arm-length error cancels.

### Step 4: Recover the Temperature Scale

[FACT] At 101,325 Pa, pure ice melts at 0 °C and pure water boils at about 100 °C.
<!-- source: BIPM, ITS-90 supplementary information; CRC Handbook of Chemistry and Physics -->

[METHOD] Mark a sealed alcohol or oil thermometer; do not make or open mercury instruments.

1. Pack crushed clean ice and a little pure water around the bulb.
2. Wait until the liquid stays still for 5 minutes and mark 0 °C.
3. For an alcohol thermometer, mark a second point in warm water against a surviving thermometer.
4. For an oil thermometer proven safe at 100 °C, use steam above boiling water instead.
5. Correct that steam point for elevation before marking it.
6. Divide the distance evenly between the two known marks.

Water boils about 1 °C lower for each 300 m of elevation.
At 900 m, mark the boiling point as about 97 °C.

> **Why This Rule Exists:** An alcohol thermometer can burst in boiling water, and an uncorrected boiling mark spoils the whole scale.

### Build the Remaining Units

| Unit | Practical reconstruction |
|---|---|
| Newton | Weight of 0.102 kg at normal gravity |
| Pascal | 1 N spread over 1 m² |
| Bar | Water column 10.2 m high |
| Joule | 1 N moved 1 m |
| Watt | 1 J each second |
| Newton metre | 1 N acting at right angles on a 1 m lever |

Electrical units need equipment from [10.1].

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

### Worked Size Choice

A shelf bracket needs a pin at least 7 mm thick.

1. Check for a product standard that already lists pin sizes.
2. Without one, test R5: the next size above 7 is 10 mm.
3. Test R10: the next size above 7 is 8 mm.
4. Choose 8 mm if 10 mm is too heavy or does not fit.
5. Write "8 mm, R10" on the drawing.

Pipes use the locked list in [2.2], and fasteners use [7.4].
Neither list may be changed to match a Renard table.

> **Why This Rule Exists:** Fewer sizes mean fewer tools, fewer spares, and faster repairs.

## ISO 8601 Time

[STD-03] Write dates as YYYY-MM-DD and clocks as 24-hour HH:MM:SS.
Use an explicit offset when comparing records across time zones.
Use UTC only when the time source can actually provide it.

[FACT] ISO calendar dates identify days; they do not by themselves establish a synchronized clock or UTC.
<!-- source: ISO 8601-1, Date and time — Representations for information interchange -->

[METHOD] Use fixed-width numbers so records sort in date order.

| Write | Reject | Reason |
|---|---|---|
| 2027-03-04 | 4/3/27 | Day and month can be swapped |
| 2027-03-04T18:05:00 | 6:05 evening | Two readings are possible across languages |
| 2027-03-04T18:05:00+01:00 | 18:05 local | Other regions cannot compare it |

> **Why This Rule Exists:** A swapped day and month can release a quarantine or medicine batch months too early.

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

### Keep the Calendar Itself

[FACT] A year is a leap year when divisible by 4, except century years not divisible by 400.
<!-- source: ISO 8601-1, Gregorian calendar rules -->

The year 2028 is a leap year; 2100 is not.
Post the date each morning, and let two people keep separate day counts.
If the counts disagree, check the noon shadow or star records before changing either log.

> **Why This Rule Exists:** One lost day shifts planting records, medicine dates, and every later maintenance interval.

## Preventive Maintenance & Failure Modes

[METHOD] Treat these intervals as provisional local starting points, not universal SI requirements.
Set each clock-check limit from the largest offset the coordinated task can tolerate and record the observed offset.

> **Why This Rule Exists:** Regular reference checks limit the period during which undetected drift can affect measurements.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Working length reference | Monthly and after impact or suspected wear | Damage, corrosion, or disagreement between references | Remove from service; identify affected measurements and compare independent references |
| Balances and scales | Before use and weekly | Zero drift, poor repeatability, or reference disagreement | Stop use; clean and inspect, then verify with the reference mass |
| Public clocks | Daily | Offset exceeds the recorded coordination limit | Compare independent sources, correct the clock, and annotate affected records |
| Unit labels | Monthly and before issuing a drawing | Mixed units or ambiguous symbols | Quarantine affected work and correct every copy |
