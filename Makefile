# =========================================================================
# DRAFT v1.1 — Root Build & CI Makefile
# Dependencies: python3, pyyaml, pandoc, xelatex
# =========================================================================

SHELL      := /bin/bash
PYTHON     := python3
PANDOC     := pandoc
XELATEX    := xelatex

DIST_DIR   := dist
BUILD_DIR  := build
LUA_FILTER := $(BUILD_DIR)/latex/pandoc-filters/draft-tags.lua
TOC_YAML   := spec/toc-master.yaml

# Allow XeLaTeX to locate build/latex/draft-manual.cls
export TEXINPUTS := $(CURDIR)/$(BUILD_DIR)/latex//:

PANDOC_COMMON := \
	--pdf-engine=$(XELATEX) \
	--lua-filter=$(LUA_FILTER) \
	--top-level-division=chapter \
	--toc \
	--toc-depth=2 \
	-V documentclass=draft-manual

# Helper: extract ordered existing .md files for a given volume number (1, 2, or 3)
define get_vol_files
$(shell $(PYTHON) -c ' \
import sys, yaml; from pathlib import Path; \
toc = yaml.safe_load(Path("$(TOC_YAML)").read_text(encoding="utf-8")); \
vol = next(v for v in toc["volumes"] if v["volume"] == $(1)); \
files = []; missing = 0; \
for p in vol["parts"]: \
    for s in p["subsections"]: \
        fp = Path("content") / vol["slug"] / p["slug"] / s["file"]; \
        if fp.exists(): files.append(str(fp)); \
        else: missing += 1; \
if missing: sys.stderr.write(f"[vol$(1)] Note: {missing} subsection(s) not yet drafted — compiling {len(files)} existing file(s).\n"); \
print(" ".join(files)) \
')
endef

# Helper: extract volume title from spec/toc-master.yaml
define get_vol_title
$(shell $(PYTHON) -c ' \
import yaml; from pathlib import Path; \
toc = yaml.safe_load(Path("$(TOC_YAML)").read_text(encoding="utf-8")); \
vol = next(v for v in toc["volumes"] if v["volume"] == $(1)); \
print(f"Volume {vol[\"volume\"]}: {vol[\"title\"]}") \
')
endef

.PHONY: all lint lint-release cover vol1 vol2 vol3 preview clean help

all: lint cover vol1 vol2 vol3

# -------------------------------------------------------------------------
# 1. CI LINTING
# -------------------------------------------------------------------------
lint:
	$(PYTHON) $(BUILD_DIR)/ci/lint_units.py
	$(PYTHON) $(BUILD_DIR)/ci/lint_refs.py
	$(PYTHON) $(BUILD_DIR)/ci/lint_facts.py

lint-release:
	$(PYTHON) $(BUILD_DIR)/ci/lint_units.py
	$(PYTHON) $(BUILD_DIR)/ci/lint_refs.py
	$(PYTHON) $(BUILD_DIR)/ci/lint_facts.py --strict

# -------------------------------------------------------------------------
# 2. INSIDE FRONT COVER MASTER REFERENCE SHEET (1-Page A4)
# -------------------------------------------------------------------------
cover: $(DIST_DIR)/inside-cover-ref.pdf

$(DIST_DIR)/inside-cover-ref.pdf: frontmatter/inside-cover-ref.tex | $(DIST_DIR)
	$(XELATEX) -interaction=nonstopmode -output-directory=$(DIST_DIR) frontmatter/inside-cover-ref.tex
	rm -f $(DIST_DIR)/inside-cover-ref.{aux,log}

# -------------------------------------------------------------------------
# 3. FULL VOLUME BUILDS (Ordered from spec/toc-master.yaml)
# -------------------------------------------------------------------------
vol1: | $(DIST_DIR)
	$(eval FILES := $(call get_vol_files,1))
	$(eval TITLE := $(call get_vol_title,1))
	@if [ -z "$(FILES)" ]; then echo "ERROR: No drafted files found for Volume 1." >&2; exit 1; fi
	$(PANDOC) frontmatter/preface.md $(FILES) \
		$(PANDOC_COMMON) \
		-V volumetitle="$(TITLE)" \
		-o $(DIST_DIR)/DRAFT-v1.1-Vol1.pdf

vol2: | $(DIST_DIR)
	$(eval FILES := $(call get_vol_files,2))
	$(eval TITLE := $(call get_vol_title,2))
	@if [ -z "$(FILES)" ]; then echo "ERROR: No drafted files found for Volume 2." >&2; exit 1; fi
	$(PANDOC) frontmatter/preface.md $(FILES) \
		$(PANDOC_COMMON) \
		-V volumetitle="$(TITLE)" \
		-o $(DIST_DIR)/DRAFT-v1.1-Vol2.pdf

vol3: | $(DIST_DIR)
	$(eval FILES := $(call get_vol_files,3))
	$(eval TITLE := $(call get_vol_title,3))
	@if [ -z "$(FILES)" ]; then echo "ERROR: No drafted files found for Volume 3." >&2; exit 1; fi
	$(PANDOC) frontmatter/preface.md $(FILES) \
		$(PANDOC_COMMON) \
		-V volumetitle="$(TITLE)" \
		-o $(DIST_DIR)/DRAFT-v1.1-Vol3.pdf

# -------------------------------------------------------------------------
# 4. SINGLE-FILE PREVIEW & CLEANUP
# -------------------------------------------------------------------------
# Usage: make preview FILE=content/vol3-electrification/part10-power-grids/10-04-black-start-cme.md
preview: | $(DIST_DIR)
	@if [ -z "$(FILE)" ]; then echo "Usage: make preview FILE=path/to/subsection.md" >&2; exit 1; fi
	$(PANDOC) $(FILE) \
		$(PANDOC_COMMON) \
		-V volumetitle="DRAFT v1.1 — Single Section Preview" \
		-o $(DIST_DIR)/preview.pdf

$(DIST_DIR):
	mkdir -p $(DIST_DIR)

clean:
	rm -rf $(DIST_DIR)

help:
	@echo "Targets:"
	@echo "  make lint                 Run SI-unit, reference, and [FACT] linters (draft mode)"
	@echo "  make lint-release         Run strict linters (fails on NEEDS_VERIFICATION)"
	@echo "  make cover                Build dist/inside-cover-ref.pdf"
	@echo "  make vol1 / vol2 / vol3   Compile Volume I, II, or III from spec/toc-master.yaml"
	@echo "  make all                  Run lint + build cover + all three volumes"
	@echo "  make preview FILE=<path>  Compile a single Markdown subsection to dist/preview.pdf"
	@echo "  make clean                Remove dist/ directory"
