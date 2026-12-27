---
id: "2.4"
title: "Airtight Building Envelopes (100 mm Modular Grid), Seismic Ring-Beams / Flexible Timber Framing, Non-Combustible Roofs & Ember-Screened Vents"
volume: 1
part: 2
version: "1.1"
scaffolding: false
tier: "village"
depends_on: ["1.2", "1.3", "1.5", "2.5"]
page_budget: 35
diagram_ratio_target: 0.41
fact_audit_status: "unverified"
fact_verified_by: []
---

# 2.4 Building Envelopes, Frames, and Roofs

## Scope and Hard Stops

[METHOD] Use this section for single-storey homes and small workshops only.
Limit the first design to a simple rectangle, no more than 6 m wide and 12 m long.
Do not add a second floor, heavy roof, or large opening without qualified structural review.

Stop work when any of these conditions exists:

* The site has not passed the flood, slope, and fire checks in [2.5].
* The ground is loose fill, wet organic soil, or a moving slope.
* A wall leans, bulges, or cracks through its full thickness.
* A frame stands without temporary braces.
* A home will contain a fire but has no planned chimney or fresh-air supply [2.6].

> **Why This Rule Exists:** Earthquake, fire, and combustion-gas failures can kill every occupant before repair is possible.

## Set Out the 100 mm Grid

[STD-07] Set framing spans, block dimensions, rough openings, and insulation panels to 100 mm increments.

[METHOD] Draw the grid before cutting any part.

1. Fix one building corner as the origin [1.3].
2. Draw grid lines every 100 mm on the plan.
3. Dimension the structural frame to grid lines.
4. Set stud centers at 600 mm.
5. Set rough openings to whole 100 mm sizes.
6. Allow a 10 mm fitting gap on each side of a window or door frame.
7. Check both building diagonals before fixing the base.
8. Correct the layout until the diagonals agree within 5 mm.

> **Why This Rule Exists:** Unequal diagonals mean the building is not square, so panels, doors, and roof parts will not fit.

| Element | Starting grid size | Actual part rule |
|---|---|---|
| Stud spacing | 600 mm center to center | Cut insulation 5 mm oversize for a snug fit |
| Door rough opening | 1,000 × 2,100 mm | Make the outer frame 980 × 2,080 mm |
| Window rough opening | 800 × 1,000 mm | Make the outer frame 780 × 980 mm |
| Wall panel | 600 × 2,400 mm | Subtract the planned joint gap |

Worked diagonal for a 6 m × 8 m building:

$$c = \sqrt{(6\ \text{m})^2 + (8\ \text{m})^2} = 10\ \text{m}$$

## Foundation and Base

[METHOD] Build on undisturbed, well-drained mineral soil.

1. Remove all topsoil and roots.
2. Dig footings below the local frost depth, or insulate them by a tested local design.
3. Make each footing at least twice the wall thickness.
4. Place 150 mm of compacted gravel under masonry footings.
5. Build the plinth at least 300 mm above finished ground.
6. Place a continuous damp-proof layer on the plinth.
7. Use slate in lime mortar, birch bark with tar, or salvaged sheet.
8. Anchor the timber sill through the damp-proof layer.
9. Slope outside ground 50 mm per metre away for at least 2 m.

> **Why This Rule Exists:** Water that reaches a timber sill or earth wall destroys strength where the inspection view is poorest.

## Seismic Load Path

An earthquake shakes the building mass sideways.
Every part must pass that force to the ground through strong, continuous connections.

[FACT] Force equals mass times acceleration, $F=ma$.
Halving the roof mass halves its inertial force at the same acceleration.
<!-- source: Newton, Principia, Second Law of Motion -->

Worked comparison at a sideways acceleration of 3 m/s²:

| Roof mass | Sideways force |
|---:|---:|
| 10,000 kg | 30,000 N |
| 4,000 kg | 12,000 N |

This example teaches the relationship; it is not a local design load.
Obtain local earthquake history before choosing the frame and wall layout.

### Layout Rules

[METHOD] Apply these conservative starting rules.

* Keep the plan simple and nearly symmetrical.
* Place full-height bracing in all four outside walls.
* Keep openings at least 1,200 mm from outside corners.
* Limit total opening width to one-third of each wall length.
* Keep at least 600 mm of solid wall between openings.
* Place heavy stores and stoves at ground level.
* Tie roof, ring-beam, wall, sill, and foundation together.

> **Why This Rule Exists:** Weak corners and uneven bracing twist the building and concentrate damage in one wall.

### Flexible Timber Frame

[METHOD] Use straight, seasoned timber without large knots at joints.

1. Lay out sill beams and check the diagonals.
2. Join corners with pegged half-laps or mortise-and-tenon joints.
3. Raise posts and brace each one in two directions.
4. Fit the top beam before removing temporary braces.
5. Install diagonal braces in both directions in each outside wall.
6. Peg each critical joint with two dry hardwood pegs.
7. Add rope lashing or salvaged metal straps across uplift joints.
8. Check posts for plumb within 5 mm over 2,400 mm.
9. Fix roof frames directly above posts where possible.

> **Why This Rule Exists:** Pegged and strapped timber can flex without separating, while a loose post can lose its support in one shake.

Do not treat clay infill as bracing.
Tie infill to the frame with laths so it cannot fall on occupants.

### Ring-Beam

A ring-beam is a continuous tie around the top of the walls.
It holds walls together and spreads roof loads.

[METHOD] Use a timber ring-beam for the Volume I baseline.

1. Set two parallel timbers, each at least 100 × 75 mm, on the wall top.
2. Join them with cross-ties every 600 mm, like a flat ladder.
3. Overlap straight joints by at least 600 mm.
4. Stagger inner and outer joints by at least 1,200 mm.
5. Interlock and strap every corner.
6. Tie the beam down into the wall every 1,200 mm.
7. Fill gaps with firm mortar so the beam bears evenly.
8. Tie every rafter or truss to the beam.
9. Leave no break above doors or windows.

Add a second continuous band at door-lintel height in earth or masonry walls.
Use reinforced concrete ring-beams only after tested materials and steel exist [6.3].

> **Why This Rule Exists:** A break in the ring lets walls separate and drop the roof.

```diagram-spec
id: fig-2-4-01
type: first-angle-cad
scale: 1:10
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Plan of ladder-type timber ring-beam corner
  - Front elevation of interlocked and strapped corner
  - Left-side view showing wall tie and rafter tie
  - 600 mm cross-tie spacing and staggered splice callouts
  - Projection cone in title block
labels_exact:
  - "CONTINUOUS RING-BEAM"
  - "CROSS-TIES 600 mm"
  - "WALL TIES 1200 mm"
  - "OVERLAP 600 mm MINIMUM"
  - "NO BREAK AT OPENINGS"
  - "DIMENSIONS MM"
```

## Build the Wall in Control Layers

A good wall controls water, air, heat, and vapor.
Give each job to a named layer.

| Layer, inside to outside | Baseline material | Main job |
|---|---|---|
| 1 | 20 mm clay or lime plaster on lath | Airtight layer and fire resistance |
| 2 | Timber frame with 200 mm fiber insulation | Structure and heat control |
| 3 | 20 mm lime plaster or dense wood board | Wind barrier |
| 4 | 30 mm ventilated and drained gap | Drying and drainage |
| 5 | Lime render, masonry, tile, or slate cladding | Rain and ember barrier |

[METHOD] Keep the inside layer more airtight than the outside layer.
Keep the outside layers able to dry.
Never place plastic, tar, or metal sheet across the cold outside of insulation without a vented gap.

> **Why This Rule Exists:** Warm indoor air that leaks into a cold wall leaves water that causes mold, rot, and lost insulation.

### Calculate Heat Loss

[FACT] For one-dimensional steady heat flow, $R=d/\lambda$, $U=1/R_{total}$, and $P=UA\Delta T$.
<!-- source: ISO 6946, Building components and building elements — Thermal resistance and thermal transmittance -->

Use $d$ in m and thermal conductivity $\lambda$ in W/(m·K).
Test or document local insulation; loose, wet, or settled fiber performs worse.

Worked wall with 200 mm of dry fiber at $\lambda=0.045$ W/(m·K):

$$R_{fiber}=\frac{0.200}{0.045}=4.44\ \text{m}^2\text{·K/W}$$

Allow another 0.20 m²·K/W for plaster and surface air layers.

$$U=\frac{1}{4.44+0.20}=0.22\ \text{W/(m}^2\text{·K)}$$

For 100 m² of wall and a 30 K temperature difference:

$$P=0.22 \times 100 \times 30 = 660\ \text{W}$$

This estimate ignores heat through studs and air leaks.
Increase the result by 25% for a first heating estimate.

### Insulation Choices

[METHOD] Use dry sheep wool, straw, flax, hemp, or cellulose fiber.

* Protect all plant fiber behind at least 20 mm of continuous plaster.
* Pack fiber evenly; do not leave a gap at the top.
* Install only when straw or fiber feels dry and has no musty odor.
* Keep insulation out of chimney clearance zones [2.6].
* Close every rodent path with mesh or mortar.

> **Why This Rule Exists:** Hidden gaps in plaster admit flame, moisture, and rodents directly to the insulation.

## Make the Envelope Airtight

[METHOD] Draw one unbroken airtight line around the section and plan.
You must be able to trace it without lifting the pencil.

1. Assign the inside plaster as the airtight layer.
2. Seal the sill to the plinth with clay-lime mortar and compressed fiber.
3. Continue plaster behind stairs, cupboards, and boxed-in pipes.
4. Fit fiber cord between each window frame and wall.
5. Cover the cord with a plastered wood strip.
6. Seal pipe openings with fiber and plaster.
7. Fit compressible felt around doors and opening windows.
8. Seal the ceiling to the wall plaster.
9. Repair shrinkage cracks after the first heating season.

### Test for Leaks

Choose a cold, windy day.
Put out every fire before this test.

1. Close all doors, windows, and vents.
2. Hold a smoking incense stick or smoldering cord near each joint.
3. Keep it 100 mm from anything that can burn.
4. Mark each place where the smoke moves sharply.
5. Seal the leak from inside.
6. Repeat on the next windy day.
7. Reopen every ventilation path before relighting a fire.

> **Why This Rule Exists:** An airtight room without open ventilation can trap carbon monoxide and moisture.

## Provide Controlled Ventilation

Airtight does not mean unventilated.
Replace random leaks with openings that people can inspect and control.

[METHOD] Plan 10 L/s of outdoor air per person as a starting rate.
Keep a permanent, non-closing part of the vent path for occupied rooms.

1. Fit low fresh-air inlets in bedrooms and living rooms.
2. Fit high exhaust shafts in kitchens, washrooms, and toilets.
3. Leave a 20 mm gap below inside doors.
4. Carry exhaust shafts at least 500 mm above the roof.
5. Separate exhausts and inlets by at least 3 m.
6. Give every heater its own outdoor combustion-air path [2.6].
7. Test airflow with smoke on warm and cold days.
8. Open windows when condensation remains for more than one hour.

Natural airflow changes with wind and temperature.
Do not claim that a vent supplies 10 L/s unless you measured it.

[FACT] Air at room conditions stores about 1.2 kJ per m³ per K.
<!-- source: Calculated from air density 1.2 kg/m³ and specific heat 1.0 kJ/(kg·K); CRC Handbook -->

Five people at 10 L/s each need 0.050 m³/s.
At a 30 K temperature difference, heating this air requires 1,800 W.
Include that load when sizing the heater.

```diagram-spec
id: fig-2-4-02
type: cutaway
scale: 1:10
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Foundation, plinth, damp-proof layer, and timber sill
  - Five wall layers in inside-to-outside order
  - Continuous red airtight line through wall, floor, and ceiling
  - Low screened air inlet and high exhaust path
  - Window frame with fiber-cord air seal
labels_exact:
  - "AIRTIGHT LAYER"
  - "INSULATION 200 mm"
  - "WIND BARRIER"
  - "DRAINED GAP 30 mm"
  - "RAIN AND EMBER BARRIER"
  - "PLINTH 300 mm MINIMUM"
```

## Non-Combustible Roof

[METHOD] Cover every roof with clay tile, slate, or sound salvaged metal sheet.
Do not use exposed thatch, bark, timber shingles, or tarred cloth.

1. Check that the frame can carry the wet roof mass.
2. Brace the roof in both its slope and its flat ceiling plane.
3. Fit a continuous underlayer that drains to the outside.
4. Fix every tile at eaves, edges, and ridges.
5. In storm or earthquake areas, tie or peg every tile.
6. Fill open tile ends at the eaves with mortar.
7. Fit metal or mortar flashing at each chimney and wall.
8. Box in eaves with 20 mm lime plaster on lath.
9. Keep gutters clear and use metal or fired-clay gutters.

Use a crawl board or roof ladder; never stand directly on tile.
Tie off to a tested anchor when a fall could exceed 2 m.

> **Why This Rule Exists:** Falls, loose tiles, and hidden ember gaps remain dangerous even when the visible roof cannot burn.

## Ember-Screened Vents

[METHOD] Cover every roof, wall, and underfloor vent with corrosion-resistant metal mesh.
Use clear openings no larger than 3 mm.
Use salvaged mesh first; make brass or bronze mesh after [6.5].
Never use plastic, cloth, or plant-fiber mesh.

> **Why This Rule Exists:** Wind-driven embers can enter a vent and ignite the attic while the outside roof remains intact.

Mesh reduces the free opening.
For a mesh with 60% open area, find the gross vent area from the required free area:

$$A_{gross}=\frac{0.030\ \text{m}^2}{0.60}=0.050\ \text{m}^2$$

Fix mesh with metal fasteners and no edge gap larger than 3 mm.
Make every screen removable for cleaning.
Do not fit this fine mesh inside a chimney flue; soot can block it.
Use the chimney rules in [2.6].

```diagram-spec
id: fig-2-4-03
type: cutaway
scale: 1:10
projection: first-angle-cone-required
dimensions_mm: 170x110
elements:
  - Fixed clay-tile roof with sealed eave ends
  - Lime-plastered boxed eave
  - Removable metal vent screen with edge clamp
  - Rafter tied to ring-beam
  - Metal gutter without leaf debris
labels_exact:
  - "NON-COMBUSTIBLE ROOF"
  - "EMBER SCREEN 3 mm MAXIMUM"
  - "NO EDGE GAP OVER 3 mm"
  - "SEAL TILE ENDS"
  - "TIE RAFTER TO RING-BEAM"
```

## Escape from Fire

[METHOD] Provide two separate ways out of every sleeping room.
One route may be a window that opens fully without a key or tool.
Provide a clear opening at least 600 mm wide and 800 mm high.
Keep the window sill no more than 1,000 mm above the floor.
Practice escape in darkness twice each year.
Never place bars, storage, or a bed across the route.

> **Why This Rule Exists:** Smoke can block the main door before sleeping people wake.

## Lime and Dust Safety

Quicklime reacts strongly with water and can burn eyes and skin.
Add quicklime slowly to a large amount of water in an open metal or masonry pit.
Never add a small amount of water to a large pile of quicklime.
Wear eye protection, gloves, long sleeves, and boots.
Rinse lime from eyes with clean running water for at least 20 minutes and seek care.
Wet surfaces before sweeping stone, clay, or lime dust.

> **Why This Rule Exists:** Slaking lime can boil and splash, while a delay in rinsing increases eye injury.

## Release for Occupancy

[METHOD] Require an independent person to confirm every item before occupancy.

- Diagonals, plumb, bracing, and ring-beam match the drawing.
- Roof, wall, sill, and foundation ties are continuous.
- Roof and eaves have no opening larger than 3 mm without a screen.
- Both escape routes open from inside without a key.
- Ventilation works with all windows closed.
- The heating system passed [2.6].
- Water and drainage passed [2.2].
- The site approval from [2.5] is attached.

## Preventive Maintenance & Failure Modes

[METHOD] Use these provisional intervals until local weather and repair records support a reviewed revision.

> **Why This Rule Exists:** Small leaks, loose ties, and missing screens stay hidden until storm, fire, or earthquake loads arrive.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Plinth and drainage | Every 6 months and after flooding | Soft sill, damp wall, or ground sloping inward | Expose, dry, repair, and restore drainage |
| Frame and ring-beam ties | Yearly and after earthquake or severe wind | Open joints, split pegs, loose straps, or new cracks | Evacuate if load-bearing; brace and rebuild the connection |
| Airtight plaster and seals | Yearly before winter | Drafts, cracks, frost, or damp patches | Find the leak, dry the layer, and reseal |
| Ventilation paths | Monthly | Condensation, stale air, or blocked screen | Clear the full path and repeat the smoke test |
| Roof covering and gutters | Every 6 months and after storms | Slipped tile, leaf buildup, rust, or leak | Restrict access below; clean, refix, and test drainage |
| Ember screens | Monthly in fire season | Tear, corrosion, clogging, or gap over 3 mm | Replace or refasten the metal mesh |
| Escape routes | Monthly | Sticking window, lock, bars, or storage | Clear and repair the route the same day |
