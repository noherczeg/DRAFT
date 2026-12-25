# DRAFT v1.1 — Technical Writing & Formatting Style Guide

This guide defines the prose, formatting, diagram, and citation rules for all subsections in **`DRAFT` (DRAFT Remains A First Try) v1.1**. Automated checks in `build/ci/` enforce the hard rules below.

---

## 1. Voice, Grammar & Readability
* **Audience:** Working hands in a trade school, clinic, or workshop—not academics, not survivalist fiction.
* **Active Imperative Voice:** Write direct instructions (*"Tighten M10 bolts to 45 N·m"*, not *"The M10 bolts should be tightened to 45 N·m"*).
* **Sentence Length:** Keep procedural sentences under **20 words** in Volume I and under **25 words** in Volumes II–III. One action per numbered step.
* **No Filler:** Cut motivational prose, rhetorical questions, and historical trivia unless a historical failure directly illustrates a safety rule.
* **Progressive Vocabulary:** Introduce specialist terms only when they prevent ambiguity. On first use, link to the defining section (e.g., `austenitize [6.4]`, `P-trap [2.2]`).

---

## 2. Units, Numbers & Dates (CI-Enforced)
* **Strict SI Only (`[STD-01]`):** Use `mm`, `m`, `km`, `mg`, `g`, `kg`, `mL`, `L`, `s`, `K`, `°C`, `Pa`, `bar`, `N`, `N·m`, `J`, `W`, `kW`, `V`, `A`, `Ω`, `Hz`, `mol/L`, `mg/kg`.
  * **Zero imperial or legacy gauge units** (`in`, `ft`, `lb`, `psi`, `°F`, `BTU`, `hp`, `AWG`, `SWG`)—not even in parentheses.
* **Spacing:** Put a single space between a number and its unit (`45 N·m`, `121 °C`, `2.5 mm²`), except for `%` (`95%`).
* **Decimals & Thousands:** Use a period for decimals (`1.25 bar`) and a comma for 4+ digit integers (`1,435 mm`, `10,000`).
* **Dates & Time (`[STD-03]`):** Always use ISO 8601 (`YYYY-MM-DD`) and 24-hour time (`HH:MM:SS`).

---

## 3. Epistemological & Structural Tags
Prefix technical blocks with the exact tag at the start of a paragraph. `build/latex/pandoc-filters/draft-tags.lua` converts these into styled print boxes.

| Tag | When to Use | Hard Rule |
| :--- | :--- | :--- |
| **`[FACT]`** | Invariant physical laws, math, stoichiometry, phase diagrams, pathogen kill-thresholds, lethal limits. | Must include `<!-- source: Primary Reference -->` or `<!-- source: NEEDS_VERIFICATION -->` within 3 lines. Never guess safety-critical numbers. |
| **`[STD]`** | Locked global compatibility standards from `spec/standards-35.yaml`. | Cite the standard ID (e.g., `[STD-29]`). Never invent a new global standard. |
| **`[METHOD]`** | Provisional engineering recipes, shop workflows, and human-factors procedures. | Frame as v1.1 temperate-zone baseline meant to be tested/improved via `[1.5]`. |
| **`[SCAFFOLDING]`** | Temporary bootstrap hardware only. | **Allowed ONLY in `7.1`, `7.3`, and `10.7`.** Must open with: *"Build minimum viable version only — do not scale."* |

### Mandatory Safety Justifications
Immediately follow every critical safety margin, tolerance, lockout rule, or maintenance interval with a 1-sentence blockquote:

```markdown
> **Why This Rule Exists:** Trapped air pockets drop local chamber temperature below 121 °C and leave bacterial endospores viable.
```

---

## 4. Cross-References & File Structure
* **Section Pointers:** Always use `[X.X]` matching `spec/toc-master.yaml` (e.g., `[10.4]`). Never hardcode page numbers.
* **No Forward-Dependency Traps:** Volume I and II procedures must not require Volume III hardware (e.g., electric pumps or natural rubber). Use upstream workarounds (`[8.3]` absorption cooling, `[7.4]` braided graphite/hemp packing).
* **Required YAML Frontmatter:** Every subsection file must open with the canonical YAML block (`id`, `title`, `volume`, `part`, `version: "1.1"`, `scaffolding`, `tier`, `depends_on`, `page_budget`, `diagram_ratio_target`, `fact_audit_status`, `fact_verified_by`).
* **Required Closing Section:** Every technical subsection must end with a **Preventive Maintenance & Failure Modes** table:

```markdown
## Preventive Maintenance & Failure Modes

| Component / Step | Interval | Failure Symptom | Corrective Action |
| :--- | :--- | :--- | :--- |
| ... | ... | ... | ... |
```

---

## 5. Diagrams & Visuals (~44% Page Budget)
* **Zero ASCII Art:** Never draw schematics, layouts, or flowcharts using text characters.
* **Structured Specs:** Insert 2–5 `diagram-spec` fenced code blocks per subsection (proportional to `page_budget`):

```diagram-spec
id: fig-10-04-01
type: schematic | cutaway | first-angle-cad | flowchart
scale: schematic-nts | 1:1 | 1:10
projection: none | first-angle-cone-required
dimensions_mm: 170x110
elements:
  - <Exact components draw electrical or physical to>
labels_exact:
  - "<Exact [STD] and callouts codes color/texture matching prose>"
```

* **Mechanical Drawings (`[STD-04]`):** All mechanical and architectural CAD specs must set `projection: first-angle-cone-required`.
* **1:1 Templates:** Any printable cutout template (e.g., Type F socket `[10.3]`) must include a `50 mm` calibration bar.

---

## 6. Pre-Commit Verification
Run both checks before committing any draft or edit:

```bash
make lint
make preview FILE=<path/to/subsection.md>
```
