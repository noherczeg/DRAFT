# DRAFT v1.1 — Repository Copilot Instructions

This repository builds **`DRAFT` (DRAFT Remains A First Try) v1.1**, a 3-volume, 2,500-page (~44% diagrams) engineering manual targeting **Pragmatic Comfort**. Follow these rules on every edit, chat response, and generated file.

## 1. Canonical Sources of Truth
Never guess IDs, standards, or scope. Check these files first:
* `frontmatter/preface.md` — Philosophy, Pragmatic Comfort ceiling, exclusions, anti-dogma rules.
* `spec/toc-master.yaml` — Canonical volume/part/subsection IDs, file paths, page budgets, and `scaffolding` flags.
* `spec/standards-35.yaml` — All 35 locked `[STD]` global compatibility standards.

## 2. Hard Linter Rules (`make lint` Will Reject Violations)
* **Strict SI Units Only:** Use `mm`, `m`, `km`, `g`, `kg`, `L`, `°C`, `Pa`, `bar`, `N·m`, `W`, `kW`, `V`, `Hz`, `mol/L`, `mg/kg`. **Zero imperial/customary units** (`in`, `ft`, `lb`, `psi`, `°F`, `AWG`, etc.), not even in parentheses.
* **Valid Cross-References Only:** Write section pointers as `[X.X]` (e.g., `[10.4]`). Every `[X.X]` and `depends_on` entry must exist in `spec/toc-master.yaml`. Never hardcode page numbers.
* **Sourced `[FACT]` Blocks:** Every `[FACT]` paragraph or table must include `<!-- source: Primary Reference -->` within 3 lines. If uncertain of an exact safety-critical number, write `<!-- source: NEEDS_VERIFICATION -->`—never guess.

## 3. Epistemological & Structural Tags
Prefix technical blocks with the exact tag (converted by `build/latex/pandoc-filters/draft-tags.lua`):
* `[FACT]` — Non-negotiable empirical laws, math, stoichiometry, dosing (`mg/kg`), sterilization/safety limits.
* `[STD]` — Locked compatibility standards from `spec/standards-35.yaml` (cite ID, e.g., `[STD-29]`). Never invent new standards.
* `[METHOD]` — Provisional temperate-zone workflows meant to be locally tested and improved via `[1.5]`.
* `[SCAFFOLDING]` — Allowed **only** in `7.1`, `7.3`, and `10.7`. Open with: *"Build minimum viable version only — do not scale."*
* `> **Why This Rule Exists:**` — Required 1-sentence blockquote after every critical safety margin, tolerance, lockout, or maintenance interval.

## 4. Writing, Diagrams & File Conventions
* **Voice:** Practical trade-school manual for working hands. Use active imperative verbs (*"Tighten M10 bolts to 45 N·m"*). Short sentences (<20 words in Volume I).
* **No ASCII Art:** Never draw schematics or layouts in text. Use `diagram-spec` fenced code blocks (`id`, `type`, `scale`, `projection`, `dimensions_mm`, `elements`, `labels_exact`). Mechanical drawings require `projection: first-angle-cone-required`.
* **No Forward-Dependency Traps:** Volume I and II procedures must not require Volume III tech (e.g., electric pumps or natural rubber). Use upstream workarounds (`[8.3]` absorption cooling, `[7.4]` graphite/hemp packing).
* **Maintenance Table:** End every technical subsection with a **Preventive Maintenance & Failure Modes** Markdown table.
* **Preserve Verified Facts:** On edits to existing subsections, never overwrite `fact_verified_by` or downgrade `fact_audit_status: "locked"` unless you modified a `[FACT]` value (in which case reset to `"unverified"`).

## 5. Verification Commands
After editing any content or build file, verify with:
```bash
make lint
make preview FILE=<path/to/subsection.md>
```
