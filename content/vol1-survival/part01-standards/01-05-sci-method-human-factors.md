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

[METHOD] Follow this test sequence.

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

### Worked Trial: Does a New Stove Save Wood?

The village compares wood used to boil the same mass of water.
Two stoves are tested five times each, in an order drawn by lot.
Before testing, the team sets its rule: adopt only if mean savings reach 10%.

| Stove | Wood used per test | Mean | Sample standard deviation |
|---|---|---:|---:|
| Existing | 5.2, 5.0, 5.4, 5.1, 5.3 kg | 5.2 kg | 0.16 kg |
| New | 4.6, 4.4, 4.7, 4.5, 4.3 kg | 4.5 kg | 0.16 kg |

$$\text{saving}=\frac{5.2-4.5}{5.2}=0.13=13\%$$

[FACT] Suppose the stoves were truly equal.
All five new results would then be lowest by chance about 0.4% of the time.
There are 252 equally likely ways to choose five results from ten.
<!-- source: Combinatorial calculation, 1/C(10,5); Fisher, The Design of Experiments -->

The saving passes the rule and is unlikely to be chance alone.
The team still checks smoke, safety, and results from another cook before adoption.

### Record a Test

| Field | Example |
|---|---|
| Question | Does the new stove use less wood? |
| Response and unit | Wood burned per test, kg |
| Changed factor | Stove type |
| Held constant | Water mass, start temperature, pot, wood type |
| Stop condition | Smoke enters the room |
| Decision rule | Adopt at 10% or more mean saving |
| Result and limits | 13% saving; one cook, dry weather only |

[METHOD] Never test on people, drinking water, or load-bearing structures without a proven fallback.
Start small, set a stop condition, and keep the old method ready.

> **Why This Rule Exists:** A failed trial must cost a small batch, not a harvest or a life.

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

### Plot Results in Time Order

[METHOD] Draw a run chart before trusting any average.

1. Put date or sequence on the horizontal axis.
2. Put the measured value on the vertical axis, with its unit.
3. Plot each result as soon as it is measured.
4. Draw the median from at least 12 earlier results.
5. Mark every known change of operator, tool, or material.
6. Investigate eight results in a row on one side of the median.
7. Investigate any single extreme result at once.

> **Why This Rule Exists:** An average can look normal while the process drifts steadily toward failure.

[FACT] Suppose independent results are equally likely above or below the median.
Eight in a row on one stated side then occur 0.4% of the time.
<!-- source: Binomial calculation, 0.5 to the power 8 = 0.0039 -->

### Avoid Common Reasoning Errors

| Error | Example | Correction |
|---|---|---|
| Seeing only success | Counting only patients who returned | Follow every patient who started |
| Cause from timing | Rain came after a ceremony | Compare with times without it |
| Stopping when pleased | Ending tests after two good results | Fix the test count in advance |
| Tiny sample | Judging a seed from three plants | Repeat across plots and seasons |
| Trusting rank | Accepting a leader's guess | Ask for the raw record |

## Human Factors

[METHOD] Design for fatigue, distraction, hearing loss, and low light.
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

### Limit Fatigue

[METHOD] Plan hazardous work for rested people.

* Limit hazardous shifts to 8 hours, and never exceed 12 hours in an emergency.
* Give at least 11 hours between shifts.
* Schedule a 10-minute break every 2 hours, and more in heat.
* Put the most hazardous steps in daylight and early in the shift.
* Remove anyone who is ill, impaired, or awake for more than 17 hours.

> **Why This Rule Exists:** Tired people misjudge their own ability and miss steps they know well.

### Give Everyone Stop Authority

[METHOD] Let any person stop work when they see danger.

1. Say "STOP" clearly, and name the hazard.
2. Everyone pauses and makes the work safe.
3. Check the concern without arguing about rank.
4. Restart only after the named supervisor confirms the correction.
5. Thank the person, even when the concern was mistaken.

> **Why This Rule Exists:** The newest worker may be the only person who can see the hazard.

## Checklists

[METHOD] Create checklists for repeated tasks when omission could cause harm or loss.
List critical actions in workflow order and state the required evidence for each.
Include a named stop condition and the person authorized to release it.
Record completion after the action, not in advance.

Do not convert a checklist into a memory exercise or a substitute for training.
Read and perform it at the work site; do not require reading aloud when that creates a new hazard.
Signatures show who performed or verified [1.1] an action, not that the action was necessarily effective.

### Build and Test a Checklist

1. Watch the real task three times.
2. List only the steps that people miss and that cause harm.
3. Keep each checklist to nine items or fewer.
4. Place each check at a natural pause.
5. Begin each item with a verb and name the expected state.
6. Test it with someone who did not write it.
7. Date it, name an owner, and remove older copies.

Worked checklist for returning a sand filter to service [2.1]:

| Check | Required state | Evidence |
|---|---|---|
| Sand depth | 500 mm or more | Measured value in mm |
| Run to waste | 7 days completed | Start and end dates |
| Water clarity | Large print readable | Second person's reading |
| Outlet vent | Open and screened | Visual check |
| **STOP** | Any item fails | Keep flow to waste |

> **Why This Rule Exists:** Short lists get used, while long lists get signed without reading.

## Blameless Incident Review

[METHOD] Run a blameless incident review after a near miss or failure.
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

### Run the Review

1. Care for injured people and make the area safe.
2. Preserve tools, positions, and logs before cleaning.
3. Collect separate accounts within 24 hours.
4. Build one timeline from the evidence.
5. Ask what made each action seem reasonable at the time.
6. Ask why each barrier failed until you reach something the group can change.
7. Choose the strongest practical correction.
8. Name an owner and a due date.
9. Test the correction after 30 days.
10. Share the lesson without naming the person who erred.

| Strength | Type of correction | Example |
|---|---|---|
| Strongest | Remove the hazard | Replace the pit entry with outside pumping |
| Strong | Physical barrier or lock | Fit a locked tank cover |
| Medium | Checklist, sign, or second check | Add a release checklist |
| Weakest | Reminder or retraining alone | Tell workers to take care |

> **Why This Rule Exists:** A reminder relies on perfect attention, which already failed once.

## Write a "Why This Rule Exists" Note

Every critical limit, lockout, and maintenance interval needs one short reason beside it.
The note helps later workers improve a rule without repeating the original accident.

[METHOD] Use this procedure.

1. State the failure that the rule prevents.
2. Name the mechanism in plain words.
3. Write one sentence.
4. Leave out praise, threats, and history that does not explain the failure.
5. Ask a new worker what would happen if the rule were ignored.
6. Rewrite the note if the answer is wrong.

| Quality | Note |
|---|---|
| Weak | "Always do this for safety." |
| Weak | "The council decided this." |
| Strong | "Trapped air keeps the chamber too cool to kill spores." |

### Change or Remove a Rule

[METHOD] Do not remove a rule because nobody remembers its purpose.

1. Find the reason in the note, incident log, or source.
2. If no reason exists, keep the rule and investigate.
3. Show by test or evidence that the failure can no longer occur.
4. Obtain an independent review.
5. Record the old rule, new rule, evidence, and date.
6. Watch results for one full season or operating cycle.

> **Why This Rule Exists:** A safeguard that works looks unnecessary because the failure it prevents never appears.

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

### Set a First Interval

[METHOD] Use failure history when at least five failures are recorded.
Start at half the shortest recorded life.

Worked pump leathers failed after 60, 75, 80, 90, and 110 days.

$$t=0.5 \times 60=30\ \text{days}$$

Replace them every 30 days, then review after one year.
Shorten the interval at once if one fails early.
Use a tested limit instead when failure can injure people.

> **Why This Rule Exists:** The average life is unsafe because about half the parts fail before it.

### Worked Calendar Page

| Equipment | Task | Interval | Due | Done | Result | Next due |
|---|---|---|---|---|---|---|
| Hand pump 2 | Replace leathers | 30 days | 2027-03-01 | 2027-03-01 | Pass | 2027-03-31 |
| Sand filter A | Check flow | Daily | 2027-03-04 | 2027-03-04 | Slow | Clean 2027-03-05 |
| Clinic scale | Check with reference mass | 7 days | 2027-03-02 | | Overdue | Do not use |

[METHOD] Review the page at each shift start.
Assign each task to one named person.
Do critical overdue tasks before production work.

## Preventive Maintenance & Failure Modes

[METHOD] Treat review intervals as provisional and tighten them when records show ambiguity, overdue work, or repeated failures.

> **Why This Rule Exists:** Scheduled review prevents unsafe or misleading controls from remaining in use between incidents.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Checklist review | Monthly and after each related incident | Ambiguous, unused, or unverifiable step | Stop affected use; rewrite and test with a supervised operator |
| Blameless incident review | After each near miss or failure | Evidence suppressed, misconduct excused, or honest error punished | Protect good-faith reporting, preserve evidence, and separate system and conduct findings |
| Test record | Before any approval | Missing raw data, baseline, repeat, or required randomization | Reject the conclusion and repeat the affected test |
| Maintenance calendar | Weekly and at every handoff | Overdue critical work or missing result | Follow the equipment-specific overdue rule; lock out the equipment when that rule requires it [1.1] |
