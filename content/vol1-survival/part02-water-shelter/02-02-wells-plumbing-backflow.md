---
id: "2.2"
title: "Wells (Elevated Wellheads), Gravity-Fed Plumbing (mm OD), Color/Texture Pipe Coding, P-Trap Drainage & One-Way Backflow Valves"
volume: 1
part: 2
version: "1.1"
scaffolding: false
tier: "village"
depends_on: ["1.1", "1.2", "1.3", "1.5", "2.1", "2.5"]
page_budget: 30
diagram_ratio_target: 0.41
fact_audit_status: "unverified"
fact_verified_by: []
---

# 2.2 Wells, Plumbing, and Drainage

## Order of Work

[METHOD] Complete the work in this order.

1. Map wells, latrines, animal pens, drains, and flood levels.
2. Choose and approve the well site.
3. Bore, line, seal, and raise the wellhead.
4. Build the elevated tank and supply pipes.
5. Build traps, drains, vents, and the sewer backflow valve.
6. Code every pipe before it is covered.
7. Test supply and drainage separately before use.

## Site the Well

[METHOD] Place the well uphill of every waste source.
Keep at least 30 m between a well and any latrine, septic field, manure store, or animal pen.
Increase the distance in gravel, cracked rock, or soil with fast drainage.
Treat 30 m as a starting minimum, not proof of safety.

> **Why This Rule Exists:** Soil needs distance and time to remove microbes, and coarse or cracked ground provides little of either.

Survey the 100-year flood level using [2.5].
Reject a site where floodwater can stand around the casing.
Keep the drilling record, including each soil layer and its depth.

## Choose a Construction Method

| Method | Suitable ground | Person enters? | Volume I decision |
|---|---|---|---|
| Hand auger | Soft soil without large stones | No | First choice |
| Driven point | Loose sand or gravel | No | Use when a strong metal point is available |
| Sludging or hand percussion | Clay, silt, and soft rock | No | Use for deeper bores |
| Hand-dug shaft | Most soils | Yes | Do not start without all entry controls below |

### Excavation and Entry Hard Stop

[FACT] An acceptable entry atmosphere requires oxygen between 19.5% and 23.5% by volume.
Flammable gas above 10% of its lower flammable limit is hazardous.
<!-- source: 29 CFR 1910.146(b), Permit-required confined spaces -->

[METHOD] Never enter a well, pit, or tank without a calibrated gas instrument.
Also require continuous fresh air, wall support, a harness, a tested hoist, and an outside attendant.
If any item is missing, do not enter; bore the well instead.
A burning candle is not a gas test.
Never enter to rescue a collapsed worker; lift with the hoist from outside.

> **Why This Rule Exists:** Low oxygen and heavier-than-air gases give no reliable warning and commonly kill the would-be rescuer as well.

[FACT] US rules require cave-in protection at 1.52 m depth, and at shallower depth when soil shows danger.
<!-- source: 29 CFR 1926.652(a)(1), Requirements for protective systems -->

[METHOD] Support or slope every trench deeper than 1.2 m.
Keep spoil and tools at least 1 m from the edge.
Provide a ladder within 7 m of each worker.
Inspect the trench daily and after rain, frost, or vibration.

> **Why This Rule Exists:** One cubic metre of soil has a mass well over 1,000 kg and can bury a worker without warning.

## Build the Elevated Wellhead

[METHOD] Use a hand-augered bore as the baseline.

1. Bore until the hole reaches at least 3 m below the dry-season water level.
2. Lower a clean screen and casing to the full depth.
3. Fill around the screen with washed 2–6 mm gravel.
4. Seal the upper 3 m around the casing with tamped wet clay.
5. Raise the casing at least 500 mm above the finished apron.
6. Also raise it at least 500 mm above the 100-year flood level.
7. Use the higher of the two results.
8. Build a watertight apron 1.5 m wide on every side.
9. Slope the apron 20 mm per metre away from the casing.
10. Drain spilled water at least 10 m downhill to a soakaway.
11. Fit a locked, insect-tight cap and a screened, downward-facing vent.
12. Fence animals at least 10 m away.

> **Why This Rule Exists:** Most well contamination enters around the top of the casing, not through deep ground.

[METHOD] Pump or bail the new well until the water runs clear.
Measure the water level before pumping and every 10 minutes during pumping.
Set the daily yield below the rate that keeps the level stable.
Treat all water using [2.1] until repeated tests support a change.

Do not use lead, treated timber, or old fuel drums anywhere in contact with drinking water.

```diagram-spec
id: fig-2-2-01
type: cutaway
scale: schematic-nts
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Bored hole with screen and gravel pack below water level
  - Casing through 3 m tamped clay seal
  - Raised casing above apron and marked flood level
  - Sloped watertight apron and drain channel
  - Locked cap with screened downward vent
  - Animal fence and 30 m waste separation
labels_exact:
  - "100-YEAR FLOOD LEVEL"
  - "CASING +500 mm MINIMUM"
  - "CLAY SEAL 3 m"
  - "APRON SLOPE 20 mm/m"
  - "WASTE 30 m MINIMUM"
```

## Lift the Water

Use a hand lift pump or a closed bucket and windlass.
A suction pump stands above the water and pulls it upward.

[FACT] Normal air pressure can support a water column of about 10.3 m at sea level.
<!-- source: Hydrostatic calculation, p = ρgh, with 101,325 Pa standard atmosphere -->

[METHOD] Limit suction lift to 7 m.
Place the pump cylinder below the water level for deeper wells.
Seal pump rods with greased leather cups or hemp packing.
Use braided graphite/hemp gland packing when it becomes available [7.4].

## Gravity Supply

[FACT] Static water pressure depends on vertical height, not on tank width or pipe length.
Use $p=\rho g h$, where $\rho$ is 1,000 kg/m³ and $g$ is 9.81 m/s².
<!-- source: ISO 80000-4, Mechanics; standard hydrostatics -->

| Height of water above tap | Static pressure |
|---:|---:|
| 2 m | 0.20 bar |
| 5 m | 0.49 bar |
| 10 m | 0.98 bar |
| 20 m | 1.96 bar |

[METHOD] Set the tank outlet at least 5 m above the highest tap where terrain allows.
Use a natural hillside before building a tower.
A 1,000 L tank holds 1,000 kg of water, plus the mass of the tank.
Brace every tower against sideways earthquake and wind loads.
Keep people out from beneath an untested tower.

> **Why This Rule Exists:** A full tank is a heavy load placed high, and a failed brace drops the full mass at once.

### Tank Details

* Cover the tank and lock the access hatch.
* Screen the vent and overflow with mesh openings of 1.5 mm or smaller.
* Place the outlet 100 mm above the floor to leave sediment behind.
* Fit a floor-level drain for cleaning.
* Slope the overflow away from foundations.

### Estimate Friction Loss

Moving water loses pressure along the pipe.
Use the actual inside diameter, never the outside diameter.

[FACT] For water in full pipes, the Hazen–Williams estimate in metres of head is given below.
<!-- source: NEEDS_VERIFICATION — candidate: AWWA M11, Hazen–Williams formula, SI form -->

$$h_f = \frac{10.67\,L\,Q^{1.852}}{C^{1.852}\,d^{4.87}}$$

$L$ and $d$ are in m, and $Q$ is in m³/s.
$C$ is a roughness number: use 130 for smooth new pipe and 100 for old or rough pipe.

Worked example: 50 m of pipe carries 0.2 L/s, with 26 mm inside diameter and $C=100$.

$$h_f = \frac{10.67 \times 50 \times 0.0002^{1.852}}{100^{1.852} \times 0.026^{4.87}} = 0.8\ \text{m}$$

A 5 m tank height leaves about 4.2 m of head before fitting losses.

## Pipe Sizes and Materials

[STD-08] Specify every pipe by outside diameter in mm.
Use only 16, 20, 25, 32, 40, 50, 63, 75, and 110 mm.
Record the wall thickness and pressure class with every size.

| Service | Starting size | Volume I material |
|---|---|---|
| Single tap branch | 20 mm OD | Sound salvaged potable-grade pipe |
| House supply | 25 or 32 mm OD | Sound salvaged potable-grade pipe |
| Village main | 63 mm OD or larger | Salvaged pipe or bored hardwood, proof-tested |
| Hand basin drain | 40 mm OD | Glazed clay or salvaged drain pipe |
| Kitchen drain | 50 mm OD | Glazed clay or salvaged drain pipe |
| Toilet and house sewer | 110 mm OD | Glazed clay with sealed joints |

Outside diameter lets couplings match; it does not state how much water the bore carries.
Copper pipe becomes a regional option after [6.5].
Never reuse a pipe that carried fuel, chemicals, or sewage for drinking water.

[METHOD] Bury supply pipes below the locally observed frost depth.
Slope them to a drain point so exposed sections can be emptied.
Separate parallel water and sewer trenches by 3 m where space allows.
At crossings, run the water pipe at least 500 mm above the sewer.

> **Why This Rule Exists:** A cracked water pipe that loses pressure can draw in sewage from the surrounding soil.

## Color and Texture Coding

[STD-09] Apply both the color and the texture to every pipe.

| Contents | Color | Texture |
|---|---|---|
| Potable water | Blue | Smooth |
| Wastewater | Brown | Matte rough |
| Biogas or fuel | Yellow | Raised dots |
| Steam or hot | Red | Circumferential rings |
| Industrial or chemical | Purple | Diagonal hatch |

[METHOD] Reserve blue for water that has passed the approved treatment process [2.1].
Label raw-water pipes "UNTREATED — DO NOT DRINK" in words and symbols.
Do not invent a sixth color for raw water.

1. Clean and dry the pipe.
2. Apply the full color, or a band 200 mm wide.
3. Repeat bands every 2 m and beside each valve, wall, and branch.
4. Add an arrow for flow direction.
5. Form the texture so a gloved hand can identify it.
6. Have a second person identify each pipe by touch with eyes closed.
7. Photograph or draw the run before covering it.

> **Why This Rule Exists:** Two independent cues prevent a deadly cross-connection in darkness, smoke, or color-blind reading.

```diagram-spec
id: fig-2-2-02
type: schematic
scale: 1:1
projection: none
dimensions_mm: 170x110
elements:
  - Five pipe samples with matching color and texture
  - Flow arrow on each sample
  - Gloved hand testing texture
  - 50 mm calibration bar
labels_exact:
  - "POTABLE: BLUE / SMOOTH"
  - "WASTEWATER: BROWN / MATTE ROUGH"
  - "BIOGAS/FUEL: YELLOW / RAISED DOTS"
  - "STEAM/HOT: RED / RINGS"
  - "CHEMICAL: PURPLE / DIAGONAL HATCH"
  - "50 mm CALIBRATION"
```

## Protect Potable Water from Backflow

Two different devices prevent two different failures.
Do not substitute one for the other.

| Device | Location | Failure prevented |
|---|---|---|
| Air gap | Between a tap and the basin rim | Dirty basin water siphoning into the supply |
| One-way flapper valve | Main building sewer exit | Sewage or floodwater entering the building |

[METHOD] Leave a clear vertical air gap at every tap.
Make it at least twice the tap bore and never less than 25 mm.
Measure from the tap outlet to the overflow rim of the basin.
Never leave a hose end submerged in a bucket, trough, or tank.

> **Why This Rule Exists:** A pressure drop in the main can pull dirty water backward through any submerged outlet.

## P-Traps and Drains

A P-trap is a curved drain section that holds a water seal.

[STD-10] Fit a trap with a water seal at least 50 mm deep on every sanitary fixture.
Fit a flapper-style one-way backflow preventer on every main building sewer exit.

> **Why This Rule Exists:** The water seal blocks toxic and flammable sewer gas, while the flapper blocks sewage during floods.

[METHOD] Build each fixture drain in this order.

1. Place the trap within 600 mm of the fixture outlet.
2. Measure seal depth from the trap outlet weir down to the inner top of the bend.
3. Confirm at least 50 mm with a marked stick.
4. Connect a vent pipe after the trap and before the drain drops.
5. Carry the vent above the roof, away from windows and air inlets.
6. Slope small drains 20 mm per metre.
7. Slope 110 mm house sewers 10 to 20 mm per metre.
8. Fit a cleanout at each direction change and every 15 m.
9. Never fit two traps in series on one fixture.

A 6 m drain at 20 mm per metre falls 120 mm.
Pour water into rarely used drains weekly to replace evaporation.

> **Why This Rule Exists:** An unvented drain can suck the trap dry and open a direct path for sewer gas.

## Sewer Backflow Valve

[METHOD] Install the backflow preventer in a dry, accessible inspection box.

1. Place the box outside the building and downstream of every house branch.
2. Set the arrow toward the public sewer or septic tank.
3. Set the hinge at the top so outflow lifts the flap.
4. Face the flap with greased leather or another tested seal.
5. Do not require natural rubber.
6. Pour 20 L of water from the house side and confirm free opening.
7. Fill the downstream side slowly and confirm the flap closes.
8. Inspect for leaks for 30 minutes.
9. Fit a removable cover and mark it "BACKFLOW VALVE".

Stop using all drains while floodwater holds the flap closed.
House wastewater cannot leave and will rise from the lowest fixture.
Never remove or wedge open the flap to restore drainage during a flood.

```diagram-spec
id: fig-2-2-03
type: first-angle-cad
scale: 1:10
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Front and left-side views of 110 mm sewer inspection box
  - Top-hinged flapper with leather-faced seat
  - Flow arrow from building to sewer
  - P-trap detail with 50 mm water seal
  - Vent connection downstream of trap
  - Projection cone in title block
labels_exact:
  - "FLOW TO SEWER"
  - "FLAP OPEN: NORMAL FLOW"
  - "FLAP CLOSED: BACKFLOW"
  - "WATER SEAL 50 mm MINIMUM"
  - "VENT"
  - "DIMENSIONS MM"
```

## Test and Release

[METHOD] Test water and drain systems before covering any joint.

1. Fill the supply slowly from the lowest point while venting air at the top.
2. Hold full tank pressure for 24 hours.
3. Repair every leak and repeat the full test.
4. Fill each drain section with water to 1 m above its highest joint.
5. Hold for 30 minutes and mark every leak.
6. Flush the supply until it runs clear.
7. Pour colored water into each drain and confirm its route.
8. Confirm that no colored water reaches a potable outlet.
9. Have an independent person sign the as-built drawing.

Do not pressure-test with compressed air.

> **Why This Rule Exists:** Compressed air stores enough energy to burst a pipe into fast fragments, while water releases little energy.

## Preventive Maintenance & Failure Modes

[METHOD] Use these provisional intervals until local records support a reviewed revision.

> **Why This Rule Exists:** Buried plumbing faults spread disease before they become visible at a tap.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Wellhead, seal, and apron | Monthly and after flooding | Cracks, standing water, loose cap, or gaps | Close the well; repair, flush, and treat water before reopening |
| Well yield | Monthly | Falling level, sand, or cloudy water | Reduce pumping and inspect the screen and water table |
| Elevated tank | Every 6 months | Sediment, insects, algae, leaks, or loose braces | Drain, scrub, repair, and retest before use |
| Air gaps | Monthly | Submerged hose or extended tap | Restore the gap and flush the affected branch |
| Pipe codes | Every 6 months and after repair | Faded color, worn texture, or wrong arrow | Close the line until both cues are restored and checked |
| P-traps and vents | Weekly for unused fixtures; otherwise monthly | Sewer odor, gurgling, or dry trap | Refill the trap, clear the vent, and find the pressure fault |
| Sewer flapper | Every 3 months and before flood season | Debris, worn seal, or incomplete closing | Clean or replace the seal and repeat both flow tests |
