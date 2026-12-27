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

[METHOD] Build the visual dictionary in a public reference room.
Keep paper, chalk, and painted workshop copies in agreement.

## Core Symbols

[METHOD] Use shape, color, and texture together so one faded cue cannot change the meaning.
The following village signs are provisional.
They do not replace the locked pipe codes in [2.2] or road signs in [5.1].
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

> **Why This Rule Exists:** A reader in smoke, darkness, or color loss still has shape and raised cues to follow.

### Make and Place a Sign

[METHOD] Make each sign so a person can read it before reaching the hazard.

1. Name the hazard and the one action the reader must take.
2. Choose the matching meaning from the table.
3. Cut the full shape; do not paint the shape on a square board.
4. Fix the raised cue so a gloved hand can feel it.
5. Paint the color and add a contrasting border.
6. Add no more than five words in the local language.
7. Mount it between 1,400 and 1,700 mm above the standing surface.
8. Place it where the reader can still stop safely.
9. Ask three people who did not make it to state the required action.
10. Rework the sign if any person answers wrongly.

[METHOD] Set symbol height from the farthest point where a person must read it.
Start with 10 mm of symbol height for each 1 m of reading distance.
A sign read from 12 m therefore needs a symbol at least 120 mm high.
Test the result at dusk, and enlarge it if readers fail.

> **Why This Rule Exists:** A sign that is readable only beside the hazard gives no time to stop.

Remove signs when the hazard ends.
A permanent warning about an absent hazard teaches people to ignore warnings.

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

### Worked Term Card

| Field | Entry |
|---|---|
| Term | Lock out |
| Plain meaning | Make the machine unable to start until the named person releases it |
| Drawing | Valve wheel chained shut, with a tag and one lock |
| Example | Sluice gate chained closed while a worker clears the wheel |
| Counter-example | Gate closed by hand with nobody holding the key |
| Required action | Do not remove the chain; find the person named on the tag |
| Approved | Two reviewer names and an ISO 8601 date [1.2] |

### Add or Change a Term

[METHOD] Control every change to the dictionary.

1. Write the problem that the current term causes.
2. Search the dictionary for an existing term with the same meaning.
3. Draft one card using all fields.
4. Test the card with at least three learners.
5. Obtain approval from two reviewers in different trades.
6. Replace every posted copy on the same day.
7. Mark old cards "WITHDRAWN" and keep one in the archive.

> **Why This Rule Exists:** Two live meanings for one word are more dangerous than an unfamiliar word.

### Work Across Languages

Keep one symbol and one drawing for each meaning in every language.
Translate the words, not the symbol.
Ask a second speaker to translate the card back without seeing the original.
Correct the card when the two versions require different actions.

## Apprenticeship

[METHOD] Use a four-stage progression:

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

> **Why This Rule Exists:** An assessor who did not train the learner can see skill gaps the trainer has come to overlook.

### Certify by Task

[METHOD] Certify a person for a named task, not for a whole trade.

1. List each task and its hard stops on a skill card.
2. Require three correct performances on separate days.
3. Include one planned fault that the learner must notice.
4. Stop the test at once if the learner misses a hard stop.
5. Let the assessor record pass or repeat, with the reason.
6. Give the learner a dated card that lists the approved tasks and limits.
7. Retest after 12 months without practice or after a related incident.

> **Why This Rule Exists:** Skill fades without practice, and a general title hides which tasks a person can perform safely.

### Protect Critical Skills

[METHOD] Keep a public skill register for tasks the village cannot lose.

| Skill | Certified now | In training | Action |
|---|---:|---:|---|
| Filter cleaning [2.1] | 3 | 1 | None |
| Well maintenance [2.2] | 1 | 0 | Start two learners now |
| Bookkeeping review [1.4] | 2 | 1 | Train one more reviewer |

Keep at least three certified people for each critical skill.
Do not let all three travel together.

> **Why This Rule Exists:** One illness or accident can remove the only person who knows a vital task.

## Lesson Procedure

[METHOD] Keep one lesson to one task and no more than 45 minutes.

1. State the task and hard stop.
2. Point to each relevant symbol.
3. Demonstrate the full action slowly.
4. Ask the learner to narrate the steps.
5. Let the learner perform under supervision.
6. Compare the result to the drawing.
7. Record the pass or failure.
8. Log the lesson in the workshop record.

> **Why This Rule Exists:** Narration exposes a wrong idea before the learner's hands reach the hazard.

### Teach Mixed Groups

* Teach from the drawing first, then add written words.
* Let learners handle safe samples before they see the full machine.
* Repeat key limits in the learner's strongest language.
* Ask "show me" instead of "do you understand?"
* Give reading and arithmetic practice with real job cards.
* Never use shame or physical punishment; frightened learners hide errors.

[METHOD] Review each new skill after 1 day, 1 week, and 1 month.
Let the learner recall the steps before showing the card.
Adjust these intervals using local test results [1.5].

## Communication Checks

[METHOD] Reserve independent double checks [1.5] for defined high-consequence steps.
Have the second person derive or read the value before seeing the first person's result.
Avoid routine duplication that creates fatigue and rubber-stamp behavior.

[METHOD] Use closed-loop communication for instructions:

* Sender states the instruction and its limit.
* Receiver repeats both.
* Sender confirms or corrects the readback.
* Receiver acts, then reports the observed result.

Worked exchange at a sluice gate:

| Speaker | Words |
|---|---|
| Sender | "Ana, open gate 2 to the 100 mm mark. Do not pass 100 mm." |
| Receiver | "Open gate 2 to 100 mm. Do not pass 100 mm." |
| Sender | "Correct." |
| Receiver | "Gate 2 is at 100 mm. Water is flowing." |

Use names, numbers, and units.
Never answer an instruction with only "yes" or "okay".

> **Why This Rule Exists:** Readback reveals a misheard number before anyone acts on it.

### Hand Over a Shift

[METHOD] Hand over beside the equipment, not from memory elsewhere.

1. State what is running, stopped, and locked out.
2. State what changed and what remains unfinished.
3. Show each open fault and its tag.
4. Let the incoming person repeat the hard stops.
5. Walk the area together.
6. Sign the log with the date and time.

> **Why This Rule Exists:** Unfinished work is easily forgotten when the person who started it leaves.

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

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Reference-room dictionary | Monthly and after any proposed term change | Cards conflict or meanings change | Quarantine conflicting cards; reconcile against the controlled glossary |
| Safety signs | Monthly and after fading, impact, or alteration | Missing cue, wrong symbol, or ambiguous meaning | Stop affected work; restore all required cues and verify with a reader |
| Apprenticeship record | Before independent work and weekly during training | Missing assessor sign-off, or assessor also trained the learner or performed the work | Suspend independent work until a qualified independent assessor rechecks |
| Closed-loop drill | Weekly and after a communication failure | Receiver omits a key limit or copies without understanding | Repeat with independent readback and retrain |
