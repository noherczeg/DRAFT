---
id: "2.3"
title: "Sanitary Waste: Septic Systems, Composting & Biogas Digesters"
volume: 1
part: 2
version: "1.1"
scaffolding: false
tier: "village"
depends_on: ["1.2", "1.3", "1.5", "2.1", "2.2", "2.5"]
page_budget: 25
diagram_ratio_target: 0.41
fact_audit_status: "unverified"
fact_verified_by: []
---

# 2.3 Sanitary Waste

## Hard Stops

[METHOD] Apply these rules to every latrine, tank, compost bay, and digester.

* Never enter a septic tank, digester, or manure pit.
* Never lean your head into an open tank.
* Never smoke, weld, or carry a flame near a tank or gas line.
* Never discharge untreated waste to surface water.
* Never put raw human waste on food crops.
* Never build a waste system without handwashing beside it.

[FACT] Hydrogen sulfide is immediately dangerous at 100 parts per million, or 0.01% by volume.
Smell fatigues rapidly and cannot warn of continuing exposure.
<!-- source: NIOSH Pocket Guide to Chemical Hazards, Hydrogen sulfide -->

> **Why This Rule Exists:** A person can stop smelling the gas, collapse within a few breaths, and draw rescuers into the same air.

If someone falls into a tank, keep everyone else out.
Open every cover, ventilate from upwind, and lift from outside with a pole, rope, or hoist.

## Choose the System

[METHOD] Match the system to water supply, soil, groundwater, and available labor.

| System | Needs | Do not use when | Product |
|---|---|---|---|
| Ventilated pit latrine | Deep dry soil | Groundwater is within 1.5 m of the pit base | Buried sludge |
| Double-vault composting toilet | Dry cover material and steady care | Users cannot separate or manage moisture | Treated compost after storage |
| Septic tank and leach field | Piped water and draining soil | Site floods or soil stays wet | Effluent and sludge |
| Biogas digester | Daily manure, water, and gas skills | Feed is irregular or winter heat is unavailable | Fuel gas and digestate |

Start with ventilated latrines when labor is short.
Add septic systems after gravity plumbing works [2.2].
Build digesters only after a named team can inspect them daily.

### Site Separation

[METHOD] Use these provisional minimum distances.

| From waste system to | Minimum distance |
|---|---:|
| Well, spring, or drinking-water intake | 30 m |
| River, lake, or ditch | 30 m |
| House wall from septic tank | 5 m |
| House wall from biogas digester or gas holder | 10 m |
| Any flame or chimney from gas holder | 10 m |

Keep the full system above the 100-year flood level [2.5].
Keep pit bases and leach trenches at least 1.5 m above the wet-season water table.
Dig a test hole in the wettest month; do not trust a dry-season result.

> **Why This Rule Exists:** Microbes travel far through saturated or cracked ground but are held and die in unsaturated soil.

## Ventilated Pit Latrine

[METHOD] Use this as the first permanent sanitation barrier.

1. Dig or bore the pit using the excavation limits in [2.2].
2. Line at least the top 1 m to stop collapse.
3. Raise the floor slab 200 mm above surrounding ground.
4. Fit a tight lid and a dark vent pipe, 110 mm OD or larger.
5. Carry the vent 500 mm above the roof.
6. Cover the vent top with corrosion-resistant fly mesh.
7. Place a handwashing station within 5 m.
8. Close and mark the pit when waste reaches 500 mm below the slab.
9. Backfill with soil and record the closing date.

Do not open a closed pit for at least two years.

## Handwashing

Install running water and soap at every toilet and food area.
A closed container with a tap is sufficient.
Wash for at least 20 seconds, including fingertips and thumbs.
Send wash water to a covered soakaway, not an open puddle.

> **Why This Rule Exists:** A clean toilet does not stop hand-to-mouth spread when hands remain dirty.

## Septic Tank

A septic tank separates solids and starts breaking them down without air.
Its outflow still contains disease organisms.
The soil field after the tank completes much of the treatment.

[FACT] Use at least two chambers and a liquid retention time of 48 hours for moderate treatment.
With two chambers, make the first two-thirds of the total length.
<!-- source: Sasse, DEWATS, 1998; summarized by SSWM, Septic Tank -->

### Size the Tank

[METHOD] Add liquid volume and sludge storage.
Assume 80 L wastewater and 40 L yearly sludge per person until measured.

Worked example for 10 people with sludge removal every 3 years:

$$V_{liquid} = 10 \times 80\ \text{L/day} \times 2\ \text{days} = 1{,}600\ \text{L}$$

$$V_{sludge} = 10 \times 40\ \text{L/year} \times 3\ \text{years} = 1{,}200\ \text{L}$$

$$V_{total} = 1{,}600 + 1{,}200 = 2{,}800\ \text{L}$$

A tank 2.1 m long, 1.2 m wide, and 1.2 m deep to water level holds 3,024 L.
Make the first chamber 1.4 m long and the second 0.7 m long.
Add 300 mm of gas and scum space above the water.

### Build and Test

[METHOD] Use dense fired brick with a tested water-resistant lime mortar.
Use reinforced concrete after qualified production exists [6.3].

1. Set the tank on firm, level ground.
2. Build the outer walls and the dividing wall.
3. Leave the dividing-wall opening at mid-depth, below scum and above sludge.
4. Fit a downward tee at the inlet and outlet.
5. Extend the outlet tee 300 mm below the water level.
6. Set the outlet 50 mm lower than the inlet.
7. Fit a sealed access cover above each chamber.
8. Vent gas through a high pipe away from windows.
9. Fill with clean water and mark the level.
10. Investigate any fall greater than 10 mm in 24 hours after wetting the walls.
11. Lock the covers before first use.

> **Why This Rule Exists:** A leaking tank releases untreated waste, and an unlocked cover can drown or gas a child.

Never flush fats, solvents, paint, cloth, or large amounts of disinfectant.

[FACT] Household septic tanks are typically emptied every 3 to 5 years.
Inspect them at least every 3 years.
<!-- source: US EPA, How to Care for Your Septic System -->

[METHOD] Measure sludge each year with a marked pole through the access opening.
Stand upwind, and keep your face away from the opening.
Remove sludge when sludge and scum together fill 40% of the liquid depth.
This matches the sludge volume in the sizing example.
Remove it by pump, bucket pole, or siphon from outside.
Treat removed sludge as untreated human waste.

```diagram-spec
id: fig-2-3-01
type: cutaway
scale: schematic-nts
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Two-chamber tank with 1400 mm and 700 mm internal lengths
  - Inlet and outlet tees with outlet 50 mm lower
  - Scum, liquid, and sludge zones
  - Mid-depth opening in dividing wall
  - Locked access covers and high vent
  - Outlet to distribution box and leach trenches
labels_exact:
  - "DO NOT ENTER"
  - "SCUM"
  - "CLEAR ZONE"
  - "SLUDGE"
  - "WATER DEPTH 1200 mm"
  - "TO LEACH FIELD"
```

## Leach Field

### Test the Soil

[METHOD] Perform at least three soil tests across the proposed field.

1. Dig each hole to trench depth, 300 mm across.
2. Scratch smeared walls and add 50 mm of gravel.
3. Keep the hole filled with water for 24 hours.
4. Refill to 150 mm above the gravel.
5. Measure the water-level fall every 30 minutes.
6. Continue until two readings agree within 5 mm.
7. Use the slowest hole for design.

| Final fall in 30 minutes | Decision |
|---|---|
| Less than 10 mm | Reject; soil drains too slowly |
| 10 to 150 mm | Continue with a conservative design |
| More than 150 mm | Reject; soil may drain too fast to treat waste |

### Size the Trenches

[METHOD] Start at 20 L per square metre of trench base per day in tested loam.
Use a lower rate in slower soil.

$$A = \frac{800\ \text{L/day}}{20\ \text{L/(m}^2\text{·day)}} = 40\ \text{m}^2$$

Trenches 0.6 m wide need 67 m of total length.
Build four trenches of 17 m each.
Reserve an equal unused area for replacement.

1. Set trench bases level along each run.
2. Space trench centers at least 2 m apart.
3. Place 150 mm of washed gravel below the perforated pipe.
4. Cover the pipe with 50 mm of gravel and a layer of straw or cloth.
5. Backfill with 300 mm or more of soil.
6. Split flow equally with a level distribution box.
7. Plant grass only; keep trees, vehicles, and livestock away.

> **Why This Rule Exists:** Compaction and roots block the soil pores that treat the effluent.

## Composting Toilet Waste

[FACT] A static or enclosed pile must stay at 55 °C or hotter for at least 3 days.
A turned windrow must stay at 55 °C or hotter for 15 days with at least 5 turnings.
<!-- source: 40 CFR Part 503, Appendix B, Processes to Further Reduce Pathogens -->

> **Why This Rule Exists:** Cool pockets protect parasite eggs and bacteria, so one hot reading does not prove treatment.

[METHOD] Use a covered bay with an impermeable floor and leachate collection.

1. Mix one volume of waste with two to three volumes of dry carbon material.
2. Use straw, dry leaves, or untreated sawdust.
3. Aim for the feel of a wrung-out cloth.
4. Build a pile at least 1.2 m in every direction.
5. Cover the outside with 200 mm of clean straw.
6. Measure temperature at the center, edge, and base daily.
7. Turn cool outer material into the hot center.
8. Restart the count when any required reading falls below 55 °C.
9. Cure the finished pile for 12 months without adding fresh waste.
10. Label the bay with start, hot-period, and release dates.

Extend storage to 24 months when temperature records are missing or incomplete.
Use the product on trees, fiber, or fodder land first.
Never use it on root crops, salad crops, or fruit that touches soil.
Wear dedicated gloves and boots, and wash after every task.

```diagram-spec
id: fig-2-3-02
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Mix waste with dry carbon material
  - Temperature checks at three positions
  - Static or enclosed pile branch
  - Turned windrow branch
  - Restart branch for any low reading
  - Twelve-month curing and release check
labels_exact:
  - "STATIC: 55 °C / 3 DAYS"
  - "WINDROW: 55 °C / 15 DAYS / 5 TURNS"
  - "BELOW 55 °C: RESTART"
  - "CURE 12 MONTHS"
  - "NOT FOR RAW FOOD CROPS"
```

## Biogas Digester

A digester holds wet organic waste without air.
Microbes release a gas containing mainly methane and carbon dioxide.
The gas also contains hydrogen sulfide and water vapor.

[FACT] Methane can burn in air at concentrations from about 4.4% to 15% by volume.
<!-- source: NEEDS_VERIFICATION — candidate: IEC 60079-20-1, methane flammability data -->

[FACT] Use at least 25 days of retention in a temperate climate, and consider 60 days for high-pathogen feed.
Common operation is between 30 °C and 38 °C.
<!-- source: Tilley et al., Compendium of Sanitation Systems and Technologies; SSWM summary -->

### Size the Digester

[METHOD] Start with animal manure only.
Do not add toilet waste until the team has one year of stable records.
Use 60 days of retention for the first design.

Worked example for 40 kg of fresh cattle manure mixed with 40 L of water daily:

$$V = 80\ \text{L/day} \times 60\ \text{days} = 4{,}800\ \text{L} = 4.8\ \text{m}^3$$

Build at least 6 m³ total to include gas space.
Assume 0.03 m³ of gas per kg of manure at first.
The example then gives about 1.2 m³ of gas per day.
Measure actual production before promising fuel to users.

### Build for Low Pressure

[METHOD] Use a floating gas holder or fixed masonry dome proven gas-tight.
Use a water-column safety vent as the pressure limit.
A vent submerged 200 mm releases at about 0.02 bar.

$$p = 1{,}000 \times 9.81 \times 0.20 = 1{,}962\ \text{Pa} = 0.02\ \text{bar}$$

> **Why This Rule Exists:** A blocked gas outlet can lift or split the digester, while an open water column releases pressure without moving parts.

[STD-09] Mark all biogas pipes yellow with raised dots.

1. Place the digester outdoors on stable ground.
2. Insulate the walls and cover with dry straw or earth.
3. Slope gas pipes 20 mm per metre toward a condensate trap.
4. Fit a manual shutoff at the holder and at each burner.
5. Fit a water-seal flashback trap close to the holder.
6. Discharge the safety vent outdoors, 3 m above ground.
7. Run no gas pipe through a bedroom, closed wall, or chimney.
8. Test each joint with soapy water, never with a flame.
9. Protect water seals from freezing.

### Start and Purge

1. Fill with manure slurry and seed it from an active digester when possible.
2. Close the system and feed no more until gas appears.
3. Vent the first full gas-holder volume outdoors.
4. Clear all people and flames for 10 m during venting.
5. Fill again and purge the pipe to an outdoor burner.
6. Light only the outdoor burner first.
7. Connect indoor use after seven days of steady flame and leak-free checks.
8. Feed the same mass at the same time each day.

> **Why This Rule Exists:** The first gas contains trapped air and can explode inside the holder or pipe.

Use burners only in a room with permanent high and low openings.
If you smell gas, shut the holder valve, open doors, and leave.
Do not operate a switch or flame.
Repair from outside after the air clears.

### Digestate

Digestion at 30 °C to 38 °C does not make waste safe for raw food crops.
Compost digestate using the temperature rules above.
Apply animal-only digestate to soil before planting and cover it immediately.
Keep it at least 30 m from wells and surface water.

```diagram-spec
id: fig-2-3-03
type: schematic
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Manure mixing inlet and insulated digester
  - Floating gas holder with digestate outlet
  - Water-column safety vent
  - Holder shutoff, flashback trap, and condensate trap
  - Yellow raised-dot gas pipe
  - Outdoor test burner and exclusion radius
labels_exact:
  - "BIOGAS: YELLOW / RAISED DOTS"
  - "SAFETY VENT 200 mm WATER"
  - "FLASHBACK TRAP"
  - "SHUTOFF"
  - "NO FLAMES 10 m"
  - "DO NOT ENTER"
```

## Preventive Maintenance & Failure Modes

[METHOD] Use these provisional intervals until local operating records support a reviewed revision.

> **Why This Rule Exists:** Waste systems fail slowly underground but can cause sudden gas exposure, explosion, or disease outbreaks.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Latrine and handwashing station | Daily | No soap, no water, flies, odor, or broken lid | Restock, clean, and repair before continued use |
| Septic sludge and scum | Yearly | Layers together reach 40% of liquid depth | Remove from outside and treat the sludge |
| Tank covers and locks | Monthly | Crack, movement, or missing lock | Barricade immediately and replace the cover |
| Leach field | Monthly and after heavy rain | Wet ground, odor, or slow drains | Stop flow, reduce water use, and switch to the reserve area |
| Compost temperature | Daily during hot treatment | Any required reading below 55 °C | Remix, correct moisture, and restart the time count |
| Biogas joints and shutoffs | Weekly and after movement | Bubbles, odor, or pressure loss | Close the holder, vent the area, repair, and retest |
| Safety vent, flashback trap, and condensate trap | Daily | Low water, ice, blockage, or continuous bubbling | Isolate burners; restore level and find the pressure fault |
