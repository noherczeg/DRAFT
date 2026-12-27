---
id: "2.1"
title: "Drinking Water: Sand Filtration, Boiling & Solar/UV Disinfection"
volume: 1
part: 2
version: "1.1"
scaffolding: false
tier: "village"
depends_on: ["1.1", "1.2", "1.5"]
page_budget: 25
diagram_ratio_target: 0.41
fact_audit_status: "unverified"
fact_verified_by: []
---

# 2.1 Drinking Water

## Purpose and Hard Stops

[METHOD] Treat every surface source as contaminated, even when the water looks clear.
Use several barriers in series: protect the source, settle, filter, disinfect, and store safely.
Do not rely on one barrier alone.

Stop and reject the source when any of these conditions exists:

* Fuel, solvent, pesticide, or mine drainage may have entered the water.
* Dead fish, an oily film, or a sudden unexplained color or odor appears.
* The source lies downstream of a tannery, dye works, metal works, or waste dump.
* People or animals became ill after drinking it, and the cause is unknown.

> **Why This Rule Exists:** Boiling, sunlight, and sand filtration do not reliably remove dissolved poisons, and boiling concentrates those that do not evaporate.

[FACT] Boiling or disinfection does not destroy heavy metals, salts, and most other chemicals.
<!-- source: US EPA, Emergency Disinfection of Drinking Water -->

## Choose the Source

[METHOD] Rank sources by protection, not by appearance.
Prefer the highest source in this table that supplies enough water all year.

| Rank | Source | Main hazard | Minimum treatment before drinking |
|---|---|---|---|
| 1 | Protected deep well or bored well [2.2] | Natural arsenic, fluoride, or salts | Chemical screening; disinfect until testing proves safety |
| 2 | Protected spring with a sealed collection box | Surface water entering after rain | Disinfect |
| 3 | Roof rainwater after first-flush diversion | Bird droppings, roof metals | Filter and disinfect |
| 4 | Upland stream with no settlement above it | Animal waste, storm silt | Settle, filter, and disinfect |
| 5 | Lowland river, lake, or pond | Sewage, farm runoff, algae toxins | Settle, filter, and disinfect; reject during blooms |

Never collect drinking water from a roof covered with lead, asbestos, or treated timber.
Never drink from a pond with green scum, streaks, or paint-like algae.
Boiling can release algae toxins from the cells into the water.

### Chemical Screening

[FACT] Two dissolved contaminants need laboratory measurement because taste and clarity do not reveal them.
Enforceable US limits are 0.010 mg/L for arsenic and 10 mg/L for nitrate measured as nitrogen.
<!-- source: US EPA, National Primary Drinking Water Regulations, 40 CFR Part 141 -->

[FACT] Infants under six months who drink water above the nitrate limit can become seriously ill and die.
<!-- source: US EPA, National Primary Drinking Water Regulations, 40 CFR Part 141 -->

[METHOD] Test each permanent source with surviving test kits before wide use.
When no test exists, record the source as "CHEMISTRY UNKNOWN" and keep that label visible.
Do not use a well near manure stores or heavily fertilized fields for infant feeding.
Retest when laboratory chemistry becomes available [8.1].

```diagram-spec
id: fig-2-1-01
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Source inspection with reject branch
  - Settling tank
  - Slow sand filter
  - Disinfection by boiling or sunlight
  - Closed storage with tap
  - Reject branch for suspected chemicals
labels_exact:
  - "INSPECT"
  - "SETTLE"
  - "FILTER"
  - "DISINFECT"
  - "STORE"
  - "CHEMICAL RISK: REJECT"
```

## Plan the Quantity

[METHOD] Plan separate quantities for drinking and for general household use.
Start with 3 L per person per day for drinking and 20 L per person per day in total.
Raise both figures for heat, heavy labor, illness, and nursing mothers.
Boil or solar-treat the drinking and food-preparation share first.

Worked demand for 500 people:

$$Q_{total} = 500 \times 20\ \text{L/day} = 10{,}000\ \text{L/day} = 10\ \text{m}^3\text{/day}$$

$$Q_{drink} = 500 \times 3\ \text{L/day} = 1{,}500\ \text{L/day}$$

## Settle Cloudy Water

[METHOD] Settle water before it reaches the sand filter.

1. Fill a clean covered tank and let the water stand for 24 hours.
2. Draw from a point at least 150 mm above the tank floor.
3. Fill a clear bottle and stand it on a printed page.
4. Look down through the full depth of the water.
5. Send the water forward only when the large print is readable.
6. Settle again or pass it through coarse gravel when the print is not readable.
7. Drain and scrub the sludge zone when its depth reaches 100 mm.

> **Why This Rule Exists:** Silt clogs the sand bed and shields microbes from sunlight.

## Slow Sand Filter

A slow sand filter works mainly through a living layer at the sand surface.
It is not a simple strainer.
Keep the layer wet, fed, and undisturbed.

[FACT] Slow sand filters usually operate at 0.1 to 0.3 m³ per hour for each square metre of bed.
<!-- source: Huisman and Wood, Slow Sand Filtration, WHO, 1974; summarized by SSWM -->

[FACT] A slow sand filter is generally not effective against most dissolved chemicals.
<!-- source: Huisman and Wood, Slow Sand Filtration, WHO, 1974; summarized by SSWM -->

### Size the Bed

[METHOD] Design at the slowest rate, 0.1 m/h, until local tests support a faster rate.
Build at least two beds, and size each bed for the full daily demand.

$$A = \frac{Q}{v \times t} = \frac{10\ \text{m}^3\text{/day}}{0.1\ \text{m/h} \times 24\ \text{h/day}} = 4.2\ \text{m}^2$$

A 500-person village therefore needs two beds of at least 4.2 m² each.
A bed of 2.0 m × 2.2 m gives 4.4 m².

> **Why This Rule Exists:** A second full-size bed keeps safe water flowing while the first bed is cleaned and regrows its living layer.

### Build Layers

[METHOD] Use this starting section from top to bottom.

| Layer | Depth | Material and check |
|---|---:|---|
| Standing water | 1,000 mm | Hold constant with an overflow |
| Filter sand | 900 mm | Washed, rounded, 0.15–0.35 mm effective size |
| Fine gravel | 100 mm | 2–6 mm, washed |
| Medium gravel | 100 mm | 6–16 mm, washed |
| Coarse gravel with underdrain | 150 mm | 16–32 mm, washed |

Total internal depth is 2,250 mm plus 200 mm of clear wall above the water.
Never let the sand depth fall below 500 mm.

> **Why This Rule Exists:** Too little sand shortens contact and lets microbes pass before the bed can remove them.

Effective size is the sieve opening that passes 10% of the sand by mass.
Wash sand until a shaken jar of sand and water clears within one minute.
Reject limestone sand; a drop of vinegar makes it fizz.

[METHOD] Raise the outlet pipe so its highest point sits 50 mm above the sand surface.
Vent that high point to open air through a screened opening.

> **Why This Rule Exists:** The raised, vented outlet keeps the living layer underwater even when the inflow stops.

```diagram-spec
id: fig-2-1-02
type: cutaway
scale: 1:10
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Watertight masonry box with cover
  - Inlet with splash plate and constant-level overflow
  - 1000 mm standing water
  - 900 mm filter sand
  - Three graded gravel layers and underdrain
  - Outlet riser peak 50 mm above sand surface with screened vent
  - Outlet flow-control valve and drain-to-waste branch
labels_exact:
  - "STANDING WATER 1000 mm"
  - "FILTER SAND 900 mm"
  - "MINIMUM SAND 500 mm"
  - "OUTLET 50 mm ABOVE SAND"
  - "TO WASTE"
  - "TO DISINFECTION"
```

### Start the Filter

1. Fill the empty bed slowly from the bottom to push air out.
2. Add raw water from the top without disturbing the sand.
3. Set the outlet flow to 0.1 m/h.
4. Send all filtered water to waste or irrigation for at least 21 days.
5. Keep water flowing day and night.
6. Inspect clarity daily and record flow, date, and operator.
7. Connect the filter to the disinfection stage only after an independent double check [1.5].

Disinfect the filtered water even after the filter matures.
Cold weather slows the living layer, so use the slowest rate in winter.

> **Why This Rule Exists:** A new bed has little biological activity and can pass disease organisms while its water already looks clear.

### Clean the Filter

[METHOD] Clean the bed when the fully open outlet can no longer deliver the required flow.

1. Transfer the full load to the second bed.
2. Lower the water to 100 mm below the sand surface.
3. Scrape off the top 10 to 20 mm with a flat shovel.
4. Work from boards, and wear clean boots used only for this task.
5. Refill from below with filtered water.
6. Run to waste for at least 7 days before reconnecting.
7. Record the remaining sand depth.
8. Restore full depth with washed sand before the bed reaches 500 mm.

## Boiling

[FACT] Bring clear water to a rolling boil for at least 1 minute.
Boil for 3 minutes at elevations above 1,000 m.
<!-- source: US EPA, Emergency Disinfection of Drinking Water -->

> **Why This Rule Exists:** Water boils at a lower temperature at high elevation, so it needs more time to give the same safety margin.

[METHOD] Follow this sequence for each batch.

1. Fill a clean pot with settled or filtered water.
2. Heat until large bubbles break across the entire surface.
3. Start timing only when stirring does not stop the bubbles.
4. Keep boiling for the full time.
5. Cover the pot and let it cool without adding ice or untreated water.
6. Pour into a disinfected narrow-mouth container.
7. Mark the container "BOILED" with the date and time.

Small bubbles on the pot wall are dissolved air, not a boil.
Vent the fire outdoors; follow the carbon monoxide rules in [2.6].
Keep children away from hot pots, and never carry an open boiling pot.

### Fuel Budget

[FACT] Heating 1 kg of water by 1 K requires about 4.19 kJ.
<!-- source: CRC Handbook of Chemistry and Physics, Properties of Water -->

Worked fuel estimate for 1 L heated from 15 °C to 100 °C:

$$E = 1\ \text{kg} \times 4.19\ \text{kJ/(kg·K)} \times 85\ \text{K} = 356\ \text{kJ}$$

Assume dry wood supplies 16,000 kJ/kg and the stove transfers 20% to the pot.

$$m_{wood} = \frac{356}{16{,}000 \times 0.20} = 0.11\ \text{kg}$$

Boiling 1,500 L per day therefore needs about 165 kg of dry wood per day.
Use lids, shielded pots, and solar treatment to cut this load.

## Solar Disinfection

Solar disinfection uses ultraviolet light and mild heat to damage microbes.
It works only with clear water, clear containers, and enough sunlight.

[FACT] Expose clear water for at least 6 hours in sun with less than half the sky clouded.
Expose it for 2 consecutive days when cloud covers half or more of the sky.
<!-- source: NEEDS_VERIFICATION — candidate: Eawag/Sandec, SODIS Manual -->

> **Why This Rule Exists:** Short or weak exposure leaves living microbes in water that looks unchanged.

[METHOD] Use this procedure.

1. Select clear, colorless bottles of 2 L or less.
2. Reject scratched, tinted, or clouded bottles.
3. Confirm that the water passes the printed-page test.
4. Fill three-quarters full, close, and shake for 20 seconds.
5. Top up, close, and lay the bottle flat.
6. Place it in full sun on a dark or reflective surface.
7. Keep the bottle closed and still during exposure.
8. Mark the start date, start time, and sky condition.
9. Drink directly from the treated bottle within 24 hours.

Do not use this method during continuous rain; boil instead.
Do not place bottles behind window glass, which blocks part of the ultraviolet light.
Thick or tinted glass jars also reduce the dose.

Electric ultraviolet lamps need reliable power and lamp replacement.
Do not plan Volume I water safety around them.

```diagram-spec
id: fig-2-1-03
type: schematic
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Clear bottle on printed page with viewer looking down
  - Bottle three-quarters full being shaken
  - Bottles lying flat in full sun
  - Clear-sky exposure clock
  - Cloudy-sky two-day calendar
  - Continuous rain with boiling pot
labels_exact:
  - "READ PRINT"
  - "SHAKE 20 s"
  - "LAY FLAT"
  - "SUN: 6 HOURS"
  - "CLOUD: 2 DAYS"
  - "RAIN: BOIL"
```

## Safe Storage

[METHOD] Protect treated water from hands, cups, dust, insects, and animals.

* Store in a covered narrow-mouth vessel with a tap.
* Never dip a hand, cup, or ladle into the vessel.
* Keep raw-water and treated-water vessels different in shape and label.
* Scrub each treated-water vessel weekly, then rinse it with boiling water.
* Discard or re-treat treated water after 24 hours in an open or doubtful container.

Bleach dosing depends on measured chlorine strength.
Do not guess a bleach dose; use the production and testing procedure in [8.2] when available.

> **Why This Rule Exists:** Clean water is often recontaminated in the home after correct treatment.

## Respond to Illness

[METHOD] Treat two or more linked diarrhea cases as a possible water failure.

1. Tell every user to boil all drinking water.
2. Close the suspected tap or source and post a STOP sign [1.1].
3. Start oral rehydration care using [4.2].
4. Inspect the source, filter, pipes, and storage in that order.
5. Compare the locations of sick and healthy households on a map.
6. Correct the failed barrier and run the system to waste.
7. Reopen only after an independent check and a written record.

## Preventive Maintenance & Failure Modes

[METHOD] Use these provisional intervals until local flow and illness records support a reviewed revision.

> **Why This Rule Exists:** Water treatment can fail without any visible change, so scheduled checks must find the fault before illness does.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Source and catchment | Weekly and after heavy rain | New waste, dead animals, color, or odor | Close the intake; inspect upstream and use the reserve source |
| Settling tank | Weekly | Sludge deeper than 100 mm or cloudy outflow | Drain, scrub, and refill before filtering |
| Slow sand filter flow | Daily | Flow below demand with outlet fully open | Switch beds; scrape 10 to 20 mm and run to waste |
| Sand depth | At every scraping | Depth approaching 500 mm | Restore washed sand to 900 mm and restart the filter |
| Filter outlet vent | Monthly | Blocked screen or exposed sand | Clear the vent; restart as a new bed if the sand dried |
| Solar bottles | Before each use | Scratches, clouding, tint, or leaks | Remove from drinking-water service |
| Storage vessels | Weekly | Slime, odor, broken lid, or dripping tap | Empty, scrub, scald, and repair before reuse |
