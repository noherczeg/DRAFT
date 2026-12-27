---
id: "2.5"
title: "100-Year Floodplain Siting, Urban/Acoustic/Industrial Zoning & Wildfire Defensible Perimeters"
volume: 1
part: 2
version: "1.1"
scaffolding: false
tier: "village"
depends_on: ["1.1", "1.2", "1.3", "1.5"]
page_budget: 25
diagram_ratio_target: 0.41
fact_audit_status: "unverified"
fact_verified_by: []
---

# 2.5 Siting, Zoning, and Wildfire Perimeters

## Decide Before You Build

[METHOD] Approve the site before cutting a foundation, boring a well, or clearing a road.
Moving a line on a map costs little; moving a village costs years.

Reject a site for permanent homes when any of these conditions exists:

* It lies below the estimated 100-year flood level.
* It lies in a stream channel, dry wash, or likely dam-break path.
* Fresh cracks, leaning trees, or bulging ground show slope movement.
* Loose, water-filled sand lies below it in an earthquake area.
* Its only exit crosses a flood channel or dense forest.
* The soil or groundwater carries unknown industrial waste.
* The coast shows evidence of tsunami or storm-surge deposits.

> **Why This Rule Exists:** Strong walls and good workmanship cannot correct a site that floods, slides, liquefies, or traps its people.

This section gives technical siting rules only.
Land ownership and political decisions remain local.

## Define the 100-Year Flood

[FACT] A 100-year flood has a 1% chance of being equaled or exceeded in any year.
It does not arrive on a 100-year schedule.
<!-- source: USGS, Floods and Recurrence Intervals -->

[FACT] For independent years, the chance of at least one such flood is $P=1-(1-0.01)^n$.
<!-- source: Binomial probability identity applied to annual exceedance probability -->

| Period | Chance of at least one 100-year flood |
|---:|---:|
| 1 year | 1% |
| 10 years | 9.6% |
| 30 years | 26% |
| 50 years | 39% |
| 100 years | 63% |

Forest clearing, paved ground, levees, and climate change can raise future levels.
Two severe floods can occur in consecutive years.

## Find the Flood Level

[METHOD] Combine all available evidence, then use the highest credible level.

1. Collect old flood maps, bridge records, photographs, and survey benchmarks.
2. Ask at least five long-term residents separately about the highest water.
3. Inspect both banks for silt lines, debris, scars, and flood-deposited sand.
4. Mark each point with a stake and record its evidence.
5. Survey every mark from one fixed benchmark [1.3].
6. Draw the water-surface slope between upstream and downstream marks.
7. Extend the highest credible surface across the site map.
8. Compare the result with any official 100-year map.
9. Use the higher result and add 1 m of freeboard.
10. Have a second person repeat the level calculation independently.

> **Why This Rule Exists:** Freeboard covers waves, debris jams, survey error, and floods larger than the available records.

Do not claim a calculated 100-year level from a short local memory.
Label it "ESTIMATED FLOOD LEVEL" until records support a statistical estimate.
Record annual peak water levels every year from now on.

### Worked Level Calculation

A trusted benchmark stands at 50.00 m.
The surveyed flood mark is 1.80 m below it.

$$z_{flood}=50.00-1.80=48.20\ \text{m}$$

$$z_{build}=48.20+1.00=49.20\ \text{m}$$

Set the lowest occupied floor at or above 49.20 m.
Set wellheads using the more detailed rule in [2.2].

```diagram-spec
id: fig-2-5-01
type: cutaway
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - River channel and wider floodplain
  - Surveyed flood marks on both banks
  - Estimated 100-year flood surface
  - One metre freeboard line
  - House, wellhead, and store above build level
  - Pasture below flood level
labels_exact:
  - "NORMAL WATER"
  - "ESTIMATED FLOOD LEVEL 48.20 m"
  - "FREEBOARD 1.00 m"
  - "MINIMUM FLOOR 49.20 m"
  - "PASTURE ONLY"
```

## Assign Land by Consequence

[METHOD] Put the hardest-to-replace functions on the safest land.

| Land | Allowed use | Prohibited use |
|---|---|---|
| Flood channel | Open water, reeds, and removable crossings | Any building, tank, fence line, or waste |
| Below estimated flood level | Pasture, hay, flood-tolerant trees | Homes, wells, latrines, fuel, grain, or chemicals |
| Between flood level and freeboard level | Open workshops and gardens | Sleeping, clinics, archives, or bulk food |
| Above freeboard level | Homes, wells, workshops, and roads | Uses that threaten the water source |
| Highest secure land | Clinic, grain and seed store [5.3], archive [5.4] | High-fire or explosive hazards |

Keep natural floodplains open.
Do not place fill in one property if it pushes water onto another.

### Flood Warning and Evacuation

[FACT] About 150 mm of fast-moving water can knock down an adult.
About 300 mm of rushing water can carry away most cars.
<!-- source: US National Weather Service, Turn Around Don't Drown -->

> **Why This Rule Exists:** People consistently judge depth and speed poorly, so no crossing depth is safe to guess.

[METHOD] Prepare the warning system before the flood season.

1. Paint river gauges at 100 mm steps.
2. Set WATCH, MOVE, and OUT levels from travel time and past floods.
3. Assign two people to read gauges day and night during heavy rain.
4. Use a bell pattern that every resident knows.
5. Mark two walking routes to high ground.
6. Move children, patients, and livestock at the MOVE level.
7. Finish evacuation before water crosses either route.
8. Never walk, ride, or drive through floodwater.
9. Return only after wells, buildings, and slopes pass inspection.

After flooding, follow the treatment rules in [2.1].
Assume every submerged well, food store, and latrine is contaminated.

## Check Slope and Ground

[METHOD] Inspect at least 100 m above and below each building site.

* Dig test pits to at least 1.5 m without entering an unsupported pit.
* Record soil layers, seepage, roots, and buried fill.
* Check after heavy rain for springs and slumps.
* Keep buildings away from cliff tops and slope bases by at least the slope height.
* Avoid natural slopes steeper than 20% without qualified ground review.
* Do not cut the toe of a slope or pile soil at its top.
* Direct roof and road water away from slopes.

> **Why This Rule Exists:** Added water and a cut slope base can turn slow soil movement into a sudden slide.

## Separate Incompatible Uses

[METHOD] Zone by smoke, noise, fire, odor, runoff, and traffic.
Start with these distances to homes, schools, and clinics.

| Activity | Starting distance | Main reason |
|---|---:|---|
| Quiet shops, bakery, tailoring | 10 m | Fire access and light noise |
| Carpentry, handcarts, dry storage | 30 m | Dust, noise, and fire |
| Smithy, grain mill, small livestock pens | 100 m | Sparks, noise, odor, and flies |
| Lime kiln, brick kiln, charcoal storage | 300 m | Smoke, heat, and fire |
| Tannery, dye works, slaughterhouse | 500 m and downstream | Odor and polluted wastewater |
| Smelting, bulk chemicals, or waste burning | 1,000 m minimum; site review required | Toxic smoke and accidental release |

These figures are provisional starting points, not proof of safety.
Do not site explosives from this table; use the controls in [8.5].

> **Why This Rule Exists:** Distance reduces smoke, noise, and fire exposure when controls fail, but it does not replace those controls.

### Read the Wind

1. Fly a cloth strip on a 5 m pole in open ground.
2. Record direction and strength three times daily for one year.
3. Count the readings from each of eight directions.
4. Mark both common winds and calm nights on the map.
5. Place smoke and odor sources where common winds carry away from homes.
6. Check cold-air valleys separately, because smoke collects there at night.

Do not wait one year for urgent shelter.
Use local memory first, keep industrial plots temporary, and revise after records exist.

### Control Noise

[FACT] From a small source in open air, sound pressure halves when distance doubles.
<!-- source: Inverse-square law for spherical spreading; ISO 9613-2, geometric divergence -->

A hard ground surface, valley, or wall reflection can weaken this effect.
Trees alone provide little noise reduction unless the belt is deep and dense.

[METHOD] Control noise in this order.

1. Repair loose or unbalanced machinery.
2. Enclose the source with heavy, sealed walls.
3. Point openings away from homes.
4. Add distance or an earth bank that blocks the line of sight.
5. Limit loud work to 07:00:00–19:00:00.
6. Give hearing protection to workers who must raise their voices at 1 m.

> **Why This Rule Exists:** Hearing loss develops without pain and cannot be reversed.

### Protect Water and Access

* Keep industrial runoff out of drinking-water catchments.
* Place wells uphill of latrines, animals, and industry [2.2].
* Collect workshop runoff in a lined, inspected basin.
* Provide two routes from each neighborhood.
* Keep a 6 m clear width for carts, evacuation, and firefighting.
* Reserve pipe, drain, and future power corridors before selling or assigning plots.
* Use the road design and keep-right rule in [5.1].

```diagram-spec
id: fig-2-5-02
type: schematic
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Contour map with river and estimated flood boundary
  - Upstream protected drinking-water source
  - Homes and clinic above freeboard level
  - Workshop, kiln, and tannery zones at increasing distances
  - Wind rose with common-wind arrow
  - Two evacuation routes
labels_exact:
  - "WATER CATCHMENT"
  - "HOMES"
  - "CLINIC"
  - "WORKSHOPS 100 m"
  - "KILNS 300 m"
  - "TANNERY 500 m DOWNSTREAM"
  - "COMMON WIND"
  - "ROUTE A"
  - "ROUTE B"
```

## Wildfire Defensible Perimeter

Homes ignite from embers, radiant heat, and direct flame.
A clear perimeter works only with the roof and vent details in [2.4].

[METHOD] Measure each zone from the furthest edge of the building or attached deck.

| Zone | Distance | Required condition |
|---|---:|---|
| Immediate | 0 to 1.5 m | Bare soil, gravel, stone, or brick; no plants, wood, or furniture |
| Intermediate | 1.5 to 9 m | Low, watered plants in separated groups; no continuous fuel |
| Extended | 9 to 30 m | Thinned trees, no ladder fuels, and no dead brush |

<!-- source: NEEDS_VERIFICATION — candidate: NFPA, Preparing Homes for Wildfire, Home Ignition Zones -->

> **Why This Rule Exists:** The first metres matter most because embers ignite dry material that then burns against the wall.

### Prepare the Perimeter

1. Remove leaves and needles from roofs, gutters, and corners.
2. Clear the Immediate zone to mineral soil or stone.
3. Keep dry grass below 100 mm in the Intermediate zone.
4. Remove dead branches and all branches within 3 m of a chimney.
5. Leave at least 3 m between separate tree crowns.
6. Prune tree branches to 2 m above ground, without removing over one-third of the crown.
7. Remove shrubs growing below trees.
8. Store firewood at least 10 m from buildings and uphill when possible.
9. Keep fuel gas and liquid fuel outside the first 10 m.
10. Compost or chip cuttings; burn only during safe, supervised conditions.

### Increase Distance on Slopes

[METHOD] Extend the downhill perimeter because fire climbs quickly.

| Slope below the building | Downhill distance |
|---|---:|
| Less than 20% | 30 m |
| 20% to 40% | 45 m |
| More than 40% | 60 m and qualified review |

Leave roots and low ground cover in place on erodible slopes.
Do not cause a landslide while preparing for fire.

> **Why This Rule Exists:** Flames lean toward uphill fuel and preheat it before direct contact.

### Water and Evacuation

* Store at least 10,000 L of firefighting water for each building cluster.
* Elevate it or provide a hand pump that works without electricity.
* Mark the tank "FIRE WATER — NOT FOR DRINKING" unless it meets [2.1].
* Keep hoses, buckets, shovels, and metal rakes beside the tank.
* Post two evacuation routes and one meeting point.
* Leave early when smoke or flame may cut either route.
* Close doors, windows, and vents; leave gates unlocked.
* Do not stay to defend a building without trained crews and a tested refuge.

> **Why This Rule Exists:** Late evacuation is deadly because smoke, fallen trees, and traffic can close both routes at once.

```diagram-spec
id: fig-2-5-03
type: schematic
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Building plan with three measured zones
  - Non-combustible Immediate zone
  - Separated plants in Intermediate zone
  - Thinned trees in Extended zone
  - Increased downhill clearance arrow
  - Fire-water tank and two evacuation routes
labels_exact:
  - "IMMEDIATE 0-1.5 m"
  - "INTERMEDIATE 1.5-9 m"
  - "EXTENDED 9-30 m"
  - "EXTEND DOWNHILL"
  - "FIRE WATER 10,000 L"
  - "TWO EXITS"
```

## Approve the Site

[METHOD] Produce one signed site file before construction.

1. Attach the contour map, benchmark, and flood evidence.
2. Mark flood, slope, water, wildfire, and industry zones.
3. Mark the two evacuation routes and meeting point.
4. Record unresolved evidence and the person assigned to resolve it.
5. Walk the site during or soon after heavy rain.
6. Obtain an independent double check [1.5] of levels and distances.
7. Reject or revise the site when any hard stop remains.
8. Store the approved file with the archive set.

## Preventive Maintenance & Failure Modes

[METHOD] Use these provisional intervals until local hazard records support a reviewed revision.

> **Why This Rule Exists:** Land, vegetation, and neighboring uses change, so an old approval can become unsafe.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Flood map and gauge | Yearly and after each flood | New high mark, moved channel, or damaged gauge | Resurvey, raise the build level, and update every copy |
| Slope inspection | Every 6 months and after heavy rain | New cracks, springs, leaning trees, or movement | Evacuate affected homes and obtain ground review |
| Zoning map | Yearly and before a new industry | Homes or hazardous work too close together | Stop expansion; relocate, contain, or limit the activity |
| Industrial runoff basin | Monthly and after heavy rain | Leak, overflow, odor, or color | Stop discharge and protect downstream water users |
| Wildfire zones | Monthly in fire season | Dry grass, leaves, dead brush, or stored fuel | Clear the zone before the next high-wind day |
| Evacuation routes and alarm | Every 6 months | Blocked route, missed signal, or slow drill | Repair, retrain, and repeat the drill |
