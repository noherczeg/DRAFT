---
id: "2.6"
title: "High-Efficiency Heating (Rocket Mass Heaters) & Double-Pane Glazing"
volume: 1
part: 2
version: "1.1"
scaffolding: false
tier: "village"
depends_on: ["1.2", "1.3", "1.5", "2.4", "2.5"]
page_budget: 30
diagram_ratio_target: 0.41
fact_audit_status: "unverified"
fact_verified_by: []
---

# 2.6 Heating and Glazing

## Combustion Hard Stops

[METHOD] Apply these rules to every stove, heater, lamp, and indoor cooker.

* Never burn fuel indoors without a working chimney to open air.
* Never use a charcoal brazier in a house, tent, or closed workshop.
* Never sleep while a fire or glowing ember remains in a rocket heater.
* Never fit a damper that can fully close the exhaust path.
* Never burn treated, painted, wet, or glued wood, plastic, or waste.
* Never light the fire when smoke flows back into the room.
* Never run a kitchen or washroom fan that can reverse the chimney draft.

[FACT] Carbon monoxide is a colorless, odorless, and tasteless toxic gas from incomplete combustion.
<!-- source: WHO, Ambient (outdoor) air quality and health fact sheet -->

> **Why This Rule Exists:** Carbon monoxide gives no sensory warning, and a sleeping person may never wake.

[FACT] Indoor carbon monoxide should not exceed 100 mg/m³ for 15 minutes or 35 mg/m³ for 1 hour.
It should not exceed 10 mg/m³ for 8 hours or 4 mg/m³ for 24 hours.
<!-- source: NEEDS_VERIFICATION — candidate: WHO indoor (2010) and global (2021) air quality guidelines -->

Most villages cannot measure these limits in Volume I.
Treat any smoke leak or backdraft as a dangerous exposure.

### Emergency Response

Suspect carbon monoxide when people near a fire develop headache, dizziness, nausea, or confusion.
Several sick people or animals in one building strengthen the warning.

1. Move everyone into outdoor air at once.
2. Open doors only while leaving; do not stay to find the leak.
3. Call for help and count every occupant.
4. Start CPR when a person is not breathing normally [4.2].
5. Give medical oxygen when available.
6. Let the fire burn out; do not re-enter to extinguish it.
7. Tag the heater STOP and find the cause before another fire.

## Calculate the Heating Load

[METHOD] Improve the envelope before enlarging the heater [2.4].
Add wall, roof, floor, glazing, and ventilation loads.

Worked home at 20 °C indoors and −10 °C outdoors:

| Load | Estimate |
|---|---:|
| Walls, including 25% allowance | 825 W |
| Roof and floor | 1,000 W |
| 10 m² of double glazing | 840 W |
| Fresh air for five people | 1,800 W |
| **Total** | **4,465 W** |

Round the design load to 4.5 kW.
The roof and floor figure is an example; calculate your own with $P=UA\Delta T$.

### Estimate Daily Wood

[METHOD] Assume dry wood holds 16 MJ/kg and the heater delivers 75% to the home.
Measure the real efficiency through controlled local trials [1.5].

$$E_{day}=4.5\ \text{kW} \times 86{,}400\ \text{s}=388{,}800\ \text{kJ}=389\ \text{MJ}$$

$$m_{wood}=\frac{389}{16 \times 0.75}=32\ \text{kg/day}$$

This is a severe design day, not an average day.
At 3 kg of wood per hour, this load needs about 11 hours of burning.
Plan attended burns in two or three sessions.

> **Why This Rule Exists:** An undersized fuel store tempts people to burn wet wood or block ventilation in severe cold.

## How the Heater Works

A rocket mass heater burns small wood quickly in an insulated passage.
Hot gas rises in the heat riser, then gives heat to a heavy bench or bell.
The chimney carries the cooled gas outdoors.

| Part | Job | Common fatal error |
|---|---|---|
| Feed tube | Holds upright wood | Tall feed starts acting as a chimney |
| Burn tunnel | Carries flame sideways | Rough joints or ash choke the flow |
| Insulated heat riser | Completes burning and creates draft | Heavy uninsulated brick keeps the fire cool |
| Bell or barrel | Releases quick heat | Gap above riser is too small |
| Mass bench | Stores and releases heat | Unsealed cracks leak gas |
| Chimney | Carries exhaust outdoors | Outlet sits low, cold, or against the wind |

Do not copy a drawing by eye.
Build and test the exact core outdoors before placing it in a home.

```diagram-spec
id: fig-2-6-01
type: cutaway
scale: 1:10
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Vertical feed tube with outdoor combustion-air duct
  - Horizontal burn tunnel with ash access
  - Insulated 200 mm heat riser
  - Metal or masonry bell with 60 mm top gap
  - Bench flue with cleanouts at both ends
  - Exhaust chimney rising above roof
  - Gas-flow arrows from feed to outdoors
labels_exact:
  - "FEED"
  - "BURN TUNNEL"
  - "HEAT RISER 1200 mm"
  - "TOP GAP 60 mm"
  - "CLEANOUT"
  - "MASS BENCH"
  - "EXHAUST TO OUTDOORS"
```

## Size the 200 mm Core

[METHOD] Use one 200 mm system as the first design.
Keep the gas-path area constant within the stated tolerance [1.3].
Do not reduce any part below the riser area.

[FACT] A circle has area $A=\pi d^2/4$.
<!-- source: Archimedes, Measurement of a Circle -->

$$A_{riser}=\frac{\pi \times 200^2}{4}=31{,}416\ \text{mm}^2$$

A square 180 × 180 mm passage gives 32,400 mm².

| Part | Internal starting dimension |
|---|---|
| Feed tube | 180 × 180 mm, 400 mm high |
| Burn tunnel | 180 × 180 mm, 600 mm long along its floor |
| Heat riser | 200 mm diameter, 1,200 mm high from tunnel floor |
| Gap above riser | 60 mm; never below 50 mm |
| Side gap around riser | At least 50 mm |
| Bench flue and chimney | 200 mm diameter |
| Bench flue length | No more than 6 m with two bends |

Gas leaves the riser through a ring-shaped opening.
The minimum top gap that matches riser area is one-quarter of its diameter:

$$g_{min}=\frac{\pi d^2/4}{\pi d}=\frac{d}{4}=50\ \text{mm}$$

> **Why This Rule Exists:** Any narrow point slows the exhaust and can push smoke and carbon monoxide into the room.

### Check Floor Load and Heat Storage

A bench 3.0 m long, 0.5 m wide, and 0.5 m high contains 0.75 m³.
At 1,800 kg/m³, its mass is about 1,350 kg.
Place it on ground-supported masonry, never on an unreviewed timber floor.

Assume a specific heat of 0.84 kJ/(kg·K) and a 30 K temperature change:

$$E=1{,}350 \times 0.84 \times 30=34{,}020\ \text{kJ}$$

This stores about 2 hours of heat at 4.5 kW.
Do not promise all-night heat from a small bench.
Use better insulation, more supported mass, or several small burns.

> **Why This Rule Exists:** An overloaded floor can collapse, and exaggerated storage claims lead people to leave fires burning overnight.

## Select Materials

[METHOD] Test every material in a small outdoor fire first.

| Part | Volume I material | Reject |
|---|---|---|
| Feed and tunnel lining | Dense local fired-clay brick in clay-sand mortar | River stone, concrete, or cement mortar |
| Riser lining | Thin fired-clay tile or salvaged insulating brick | Thin steel as a permanent riser |
| Riser insulation | Dry clay mixed with sifted wood ash or perlite | Asbestos or damp straw |
| Bell | Fired-clay masonry or clean salvaged steel drum | Painted, sealed, or fuel-contaminated drum |
| Bench | Clay-sand masonry with embedded clay flue | Exposed straw or timber beside the flue |

High-temperature refractory [6.3] brick is a later upgrade.
River stones can burst when trapped water boils.
Cut a drum only after it is open, empty, washed, and proven never to have held fuel or chemicals.

> **Why This Rule Exists:** Fuel vapor can explode during cutting, even when a drum looks empty.

## Keep Combustibles Clear

[METHOD] Use these minimum clearances until a tested local design proves a smaller distance.

| From | To combustible material | Clearance |
|---|---|---:|
| Exposed metal bell or barrel | Wall, bed, fabric, or furniture | 900 mm |
| Feed opening | Any combustible, including firewood | 1,200 mm |
| Masonry bench surface | Timber wall | 200 mm ventilated gap |
| Single-wall metal chimney | Timber or insulation | 450 mm |
| Masonry chimney | Timber or insulation | 50 mm ventilated gap |

<!-- source: NEEDS_VERIFICATION — candidate: NFPA 211, Chimneys, Fireplaces, Vents, and Solid Fuel-Burning Appliances -->

Do not pass a single-wall metal chimney through a combustible wall or ceiling.
Use a masonry chimney or tested insulated passage instead.
Build a non-combustible floor pad 500 mm beyond the feed opening.

> **Why This Rule Exists:** Wood heated repeatedly below its normal ignition temperature can char slowly and ignite years later.

## Build the Heater

[METHOD] Complete the outdoor core test before indoor construction.

1. Obtain an independent double check [1.5] of the plan and clearances.
2. Build a level non-combustible base on ground-supported footings.
3. Dry-stack the feed, tunnel, and riser without mortar.
4. Measure every internal passage.
5. Light a small fire and confirm steady sideways flame.
6. Correct any smoke-back outdoors.
7. Rebuild with 3 mm clay-sand joints.
8. Smooth all internal joints flush.
9. Surround the riser with 75 mm or more of dry insulation.
10. Set the bell and confirm the 60 mm top gap.
11. Lay the bench flue with continuous support and sealed joints.
12. Fit a cleanout at each bend and at the chimney base.
13. Cover the flue with at least 100 mm of dense bench mass.
14. Connect the chimney and outdoor combustion-air duct.
15. Fit a feed cover for emergency reduction, but keep the exhaust open.

### Provide Combustion Air

Run an insulated outdoor-air duct to within 200 mm of the feed.
Use a cross-section of at least 31,416 mm², measured at its narrowest point.
Screen the outdoor end with 6 mm metal mesh and inspect it weekly.
Fit a tight cover for use only when the fire and embers are fully out.

> **Why This Rule Exists:** An airtight room without supply air can pull exhaust backward through the chimney.

### Build the Chimney

[METHOD] Rise indoors or insulate the outside chimney to keep gas warm.

1. Use the full 200 mm internal diameter to the outlet.
2. Finish at least 1 m above the roof penetration.
3. Also finish at least 600 mm above anything within 3 m horizontally.
4. Use the higher result.
5. Support the chimney independently of the bench.
6. Seal and flash the roof penetration with non-combustible parts.
7. Fit a rain cap that leaves at least the full flue area open.
8. Use a coarse spark screen with openings near 12 mm when fire risk requires it.
9. Check that screen weekly for soot.

> **Why This Rule Exists:** Roof turbulence, cold flues, and blocked screens can reverse draft without warning.

## Commission and Operate

### First Drying Fires

1. Wait until mortar and bench surfaces are dry to touch.
2. Leave cleanouts open to dry air for at least 7 days.
3. Close cleanouts and make one 30-minute kindling fire.
4. Repeat once daily for 7 days, adding 15 minutes each day.
5. Stop when steam, wet patches, or widening cracks appear.
6. Seal shrinkage cracks with fine clay-sand mortar.
7. Test all joints with smoke while the draft is running.

> **Why This Rule Exists:** Fast heating turns trapped water to steam and can split masonry.

### Each Burn

1. Open the outdoor-air duct and exhaust path.
2. Confirm that no sleeping, impaired, or unattended person is in the room.
3. Hold a small flame at the feed and confirm that it pulls inward.
4. Warm a cold chimney with burning paper at the base cleanout, then close it.
5. Light kindling and wait for a strong draft.
6. Add dry sticks no thicker than 60 mm.
7. Keep wood below the feed rim.
8. Watch the fire and exhaust until the burn ends.
9. Add no fuel during the final hour before sleep.
10. Check that no flame, glow, or hot coal remains.
11. Leave the exhaust open and check it again after 30 minutes.

Use wood split and dried under cover for at least 12 months.
A dry stick feels light, shows end cracks, and burns without hissing.
Clear, nearly invisible exhaust is the goal.
Dense smoke means wet wood, low air, a cold core, or blockage.

> **Why This Rule Exists:** Slow, smoky burning wastes fuel, creates soot, and produces more carbon monoxide.

### Clean the Heater

[METHOD] Clean only after 24 hours without fire.
Wear eye protection and a close-fitting dust mask.
Place ash in a lidded metal container on bare ground, 3 m from buildings.
Hold it for at least 4 days before use or disposal.
Sweep the chimney when deposits reach 3 mm at any point.

> **Why This Rule Exists:** Hidden embers can survive for days, and thick flue deposits can fuel a chimney fire.

If a chimney fire starts, leave the building and warn others.
Do not pour water into a hot chimney.
Do not use the heater again until an independent person inspects the full flue.

```diagram-spec
id: fig-2-6-02
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Check outdoor air and open exhaust
  - Draft flame test with stop branch
  - Light dry kindling
  - Watched burn
  - Cold ember check before sleep
  - Emergency exit branch for smoke or symptoms
labels_exact:
  - "OPEN AIR AND EXHAUST"
  - "DRAFT INWARD?"
  - "NO: DO NOT LIGHT"
  - "WATCH THE FIRE"
  - "NO EMBERS BEFORE SLEEP"
  - "HEADACHE OR SMOKE: GET OUT"
```

## Double-Pane Glazing

A trapped air layer slows heat loss through a window.
The second pane helps only when both edges stay dry and draft-tight.

[METHOD] Use sound salvaged glass for Volume I.
New flat glass becomes a regional product after [6.6].
When glass is scarce, make one small double window and insulated shutters.

### Compare Heat Loss

[FACT] Add thermal resistances in series, then use $U=1/R_{total}$.
<!-- source: ISO 6946 and ISO 10077-1, thermal transmittance methods -->

[METHOD] Use surface resistance of 0.17 m²·K/W, glass conductivity of 1.0 W/(m·K), and air-gap resistance of 0.18 m²·K/W.
These are design assumptions for clear vertical glass.

$$U_{single}=\frac{1}{0.17+0.004}=5.75\ \text{W/(m}^2\text{·K)}$$

$$U_{double}=\frac{1}{0.17+0.004+0.18+0.004}=2.79\ \text{W/(m}^2\text{·K)}$$

For 10 m² and a 30 K difference, the center-of-glass loss is:

| Glazing | Heat loss |
|---|---:|
| Single 4 mm pane | 1,725 W |
| Two 4 mm panes with still air | 840 W |

Frames and air leaks add more loss.
An insulated night shutter can reduce loss further.

### Choose Size and Gap

[METHOD] Set the rough opening on the 100 mm grid [2.4].
Keep the first glass panes no larger than 600 × 800 mm.
Set a clear gap of 16 mm between panes.
Do not exceed 20 mm in the first design.

> **Why This Rule Exists:** A narrow gap conducts more heat, while a wide gap lets air circulate and carry heat across.

Use matching 4 mm panes where possible.
Reject chipped, scratched, or cracked glass.
Do not use ordinary glass in doors, low windows, or overhead roofs.

> **Why This Rule Exists:** Ordinary glass breaks into long sharp pieces that can cut an artery.

### Build a Serviceable Window

A permanently sealed glass unit needs reliable drying agents and edge seals.
Those materials are unavailable in Volume I.
Build two removable sashes instead.

1. Cut a dry, straight-grain timber frame.
2. Form an outer sash and an inner sash with 16 mm between glass faces.
3. Seal timber with boiled linseed oil and let it dry completely.
4. Clean both panes and wear cut-resistant gloves.
5. Set each pane on two thin wood blocks near its lower corners.
6. Leave 3 mm around the glass edge for movement.
7. Hold glass with wood beads and linseed-chalk putty.
8. Seal the inner sash to the frame with continuous felt.
9. Fit two 6 mm screened drain holes at the bottom of the outer sash.
10. Make the inner sash removable for cleaning and drying.
11. Slope the outer sill 100 mm per metre away from the glass.
12. Fit a wind-tight, insulated shutter that never blocks an escape route.

Lay oily rags flat outdoors to dry, or soak them in water in a lidded metal container.
Never pile them indoors.

> **Why This Rule Exists:** Drying linseed oil releases heat, and a pile of rags can ignite without a spark.

[METHOD] Seal the inside sash better than the outside sash.
This keeps warm room moisture out of the cold air gap.
If fog appears in the gap, reseal the inner sash and dry the unit.

### Release the Window

1. Check frame diagonals within 2 mm.
2. Confirm free opening and closing with no pressure on the glass.
3. Move incense smoke around the inner seal on a windy day.
4. Pour 2 L of water across the outside and check for leaks.
5. Confirm that the escape opening meets [2.4].
6. Record glass thickness, gap, and pane dimensions on the frame.

```diagram-spec
id: fig-2-6-03
type: first-angle-cad
scale: 1:1
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Front elevation of partial lower window corner
  - Left-side section through two sashes and sill
  - Two 4 mm panes with 16 mm clear gap
  - Continuous felt seal at inner sash
  - Drain hole at outer sash and sloped sill
  - Projection cone and 50 mm calibration bar
labels_exact:
  - "INSIDE: AIRTIGHT"
  - "OUTSIDE: DRAINED"
  - "GLASS 4 mm"
  - "AIR GAP 16 mm"
  - "DRAIN 6 mm"
  - "50 mm CALIBRATION"
  - "DIMENSIONS MM"
```

## Preventive Maintenance & Failure Modes

[METHOD] Use these provisional intervals until local fuel and heating records support a reviewed revision.

> **Why This Rule Exists:** Cracks, soot, blocked air, and failed seals develop gradually but can cause sudden poisoning or fire.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Draft and outdoor air | Before every fire | Flame pushes outward, smoke enters, or duct is blocked | Do not light; clear the path and repeat the flame test |
| Feed and burn tunnel | Weekly in heating season | Ash buildup, rough joint, or loose brick | Clean when cold; restore the full passage |
| Bell, bench, and flue joints | Monthly in heating season | Smoke stain, crack, odor, or hot spot | Tag STOP; repair and repeat the smoke test |
| Chimney and spark screen | Weekly for screen; monthly for flue | Blockage or deposits reaching 3 mm | Stop fires; sweep and inspect the full height |
| Combustible clearances | Monthly | Furniture moved closer or browned timber | Restore clearance and expose hidden timber for inspection |
| Window seals and drains | Every 6 months | Draft, fog, wet timber, or blocked drain | Dry, clear, and reseal the inner sash first |
| Glass and shutter | Monthly | Crack, chip, sticking sash, or blocked escape | Remove unsafe glass and restore free opening |
