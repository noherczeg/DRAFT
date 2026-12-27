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
Define planned factors and a comparable control or baseline.
Change one factor at a time for simple comparisons.
Do not assume this approach detects interactions between factors.
Record results and repeat key tests.

Test sequence:

1. State the problem and measurable response.
2. Record the baseline and relevant conditions.
3. State a falsifiable hypothesis.
4. Define acceptance and rejection criteria before testing.
5. Change one planned factor while holding other conditions constant where practical.
6. Randomize trial order when order or learning could bias the result.
7. Run the controlled test and preserve every raw result.
8. Repeat trials to estimate variability.
9. Repeat with an independent operator when operator effects matter.
10. Review effect size, variability, limitations, and contrary evidence.
11. Adopt, revise, or reject the change against the criteria from step 4.

A consistent effect can still be too small to matter in practice.

A control is a comparable baseline, not necessarily an untreated subject.
An independent operator checks reproducibility; that person does not replace repeated trials.
Make the tested process change reversible where practical.

[METHOD] Compare local process changes against a recorded baseline.
Hold empirical limits and locked compatibility specifications fixed.
Record results before adopting a changed method.

Use this rule to improve furnaces, soil practice, water filters, and shop layouts.
Never localize thermodynamics, stoichiometry, toxicity, or lethal limits.
Do not infer causation from a before-and-after comparison alone; weather, operators, materials, and learning can change together.

## Basic Statistics

[FACT] For observations $x_1,\ldots,x_n$, the arithmetic mean is $\bar{x}=\sum_{i=1}^{n}x_i/n$.
The median is the middle ordered value, or the mean of the two middle values when $n$ is even.
<!-- source: NIST/SEMATECH e-Handbook of Statistical Methods, Measures of Location -->

[FACT] Sample variance is $s^2=\sum_{i=1}^{n}(x_i-\bar{x})^2/(n-1)$ for $n>1$.
Sample standard deviation is $s=\sqrt{s^2}$ and retains the measurement unit.
<!-- source: NIST/SEMATECH e-Handbook of Statistical Methods, Measures of Scale -->

[METHOD] Record every observation, its unit, conditions, and order before calculating summaries.
Report $n$, minimum, maximum, mean, median, and sample standard deviation when $n>1$.
Use the median and range alongside the mean when extreme values may distort the result.
Do not calculate sample standard deviation for one observation.
Do not discard an outlier without a documented measurement or assignment cause.

Worked example using five length readings in mm: 10, 11, 10, 12, 12.

$$\bar{x}=\frac{10+11+10+12+12}{5}=11\ \text{mm}$$

$$s=\sqrt{\frac{(-1)^2+0^2+(-1)^2+1^2+1^2}{5-1}}=1\ \text{mm}$$

Order the readings as 10, 10, 11, 12, 12.
The median is 11 mm and the range is 2 mm.
These statistics describe this sample; they do not prove that the process is stable or accurate.

[FACT] Measurement precision is closeness of agreement among indications from replicate measurements under specified conditions.
Measurement accuracy is closeness of agreement between a measured quantity value and a true quantity value.
Accuracy is a qualitative concept, not a numerical quantity.
<!-- source: JCGM 200:2012, International vocabulary of metrology, concepts 2.13 and 2.15 -->

[FACT] Measurement uncertainty is a non-negative parameter characterizing dispersion of values attributed to a measurand.
It can include systematic and random components; repeated-reading standard deviation alone is not the complete uncertainty.
<!-- source: JCGM 200:2012, International vocabulary of metrology, concept 2.26 -->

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
Make control direction and the resulting action unambiguous.

[METHOD] Apply an independent double check, defined here, before hazardous or irreversible release.
Limit the first person to safe, reversible preparation until the check is complete.
The second person independently derives the required value and reads the actual state without seeing the first result.
Compare both results and stop on disagreement.

> **Why This Rule Exists:** Independent derivation catches shared assumptions and copying errors that simultaneous observation can miss.

[METHOD] Use two people when a task requires simultaneous control.
For example, one person can maintain an exclusion zone during a hazardous release.
Do not relabel every paired task as an independent check.

Use the closed-loop communication sequence in [1.1] for spoken instructions.
Readback confirms that the instruction was heard; it does not confirm the equipment state.

## Checklists

[METHOD] Create checklists for repeated tasks when omission could cause harm or loss.
List critical actions in workflow order and state the required evidence for each.
Include a named stop condition and the person authorized to release it.
Record completion after the action, not in advance.

Do not convert a checklist into a memory exercise or a substitute for training.
Read and perform it at the work site; do not require reading aloud when that creates a new hazard.
Signatures show who performed or verified [1.1] an action, not that the action was necessarily effective.

## Blameless Incident Review

Run a blameless incident review after a near miss or failure.
Protect good-faith reporting from retaliation.
Find broken controls and contributing conditions before examining individual conduct.
Distinguish honest error, at-risk behavior, and reckless or deliberate misconduct.
Handle suspected misconduct in a separate process; blameless does not mean unaccountable.

Review fields:

| Field | Record |
|---|---|
| Event | Observable facts |
| State | Equipment and environmental condition |
| Barrier | Control that failed or worked |
| Immediate cause | Act or condition that directly produced the event |
| System cause | Process, training, or design gap |
| Correction | Action addressing the identified cause |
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
  - Blameless incident review
  - Barrier correction
  - Independent verification
labels_exact:
  - "EVENT"
  - "EVIDENCE"
  - "REVIEW"
  - "CORRECT"
  - "VERIFY"
```

## Preventive Maintenance Calendars

Use a calendar tied to the local time procedure in [1.2].
Separate inspection, lubrication, cleaning, calibration [1.2], and replacement.
Record due date, actual date, result, and next due date.

[METHOD] Set each interval from the equipment maker, an empirical limit, or documented local failure evidence.
Label provisional intervals as [METHOD] and review them using operating history.
Replace each part that has a replacement interval when that interval ends.
Do not extend an interval because the part appears sound; obtain an approved evidence-based revision first.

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

## Preventive Maintenance & Failure Modes

[METHOD] Treat review intervals as provisional and tighten them when records show ambiguity, overdue work, or repeated failures.

> **Why This Rule Exists:** Scheduled review prevents unsafe or misleading controls from remaining in use between incidents.

| Component / Step | Interval and trigger | Failure Symptom | Corrective Action |
|---|---|---|---|
| Checklist review | Monthly and after each related incident | Ambiguous, unused, or unverifiable step | Stop affected use; rewrite and test with a supervised operator |
| Blameless incident review | After each near miss or failure | Evidence suppressed, misconduct excused, or honest error punished | Protect good-faith reporting, preserve evidence, and separate system and conduct findings |
| Test record | Before any approval | Missing raw data, baseline, repeat, or required randomization | Reject the conclusion and repeat the affected test |
| Maintenance calendar | Weekly and at every handoff | Overdue critical work or missing result | Follow the equipment-specific overdue rule; lock out the equipment when that rule requires it [1.1] |
