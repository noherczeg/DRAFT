#!/usr/bin/env python3
"""Verify all [X.X] section pointers against spec/toc-master.yaml."""

import re
import sys
from pathlib import Path

try:
    import yaml
except ImportError:
    print("ERROR: PyYAML is required. Run: pip install pyyaml", file=sys.stderr)
    sys.exit(2)

TOC_PATH = Path("spec/toc-master.yaml")
TARGET_DIRS = [Path("content"), Path("frontmatter")]
REF_PATTERN = re.compile(r"\[(\d+\.\d+)\]")

def load_valid_ids() -> set[str]:
    if not TOC_PATH.exists():
        print(f"ERROR: Missing {TOC_PATH}", file=sys.stderr)
        sys.exit(2)
    data = yaml.safe_load(TOC_PATH.read_text(encoding="utf-8"))
    valid_ids = set()
    for vol in data.get("volumes", []):
        for part in vol.get("parts", []):
            for sub in part.get("subsections", []):
                valid_ids.add(str(sub["id"]))
    return valid_ids

def scan_file(path: Path, valid_ids: set[str]) -> list[str]:
    errors = []
    text = path.read_text(encoding="utf-8")
    lines = text.splitlines()

    # Check YAML frontmatter depends_on if present
    if text.startswith("---"):
        parts = text.split("---", 2)
        if len(parts) >= 3:
            try:
                fm = yaml.safe_load(parts[1]) or {}
                for dep in fm.get("depends_on", []):
                    if str(dep) not in valid_ids:
                        errors.append(
                            f"{path}:1: Invalid depends_on reference -> '{dep}'"
                        )
            except yaml.YAMLError as e:
                errors.append(f"{path}:1: Malformed YAML frontmatter -> {e}")

    # Check inline [X.X] pointers
    for lineno, line in enumerate(lines, start=1):
        for match in REF_PATTERN.finditer(line):
            ref_id = match.group(1)
            if ref_id not in valid_ids:
                errors.append(
                    f"{path}:{lineno}: Broken section reference -> '[{ref_id}]'"
                )
    return errors

def main() -> int:
    valid_ids = load_valid_ids()
    all_errors = []

    for base in TARGET_DIRS:
        if not base.exists():
            continue
        for md_file in sorted(base.rglob("*.md")):
            all_errors.extend(scan_file(md_file, valid_ids))

    if all_errors:
        print("\n".join(all_errors), file=sys.stderr)
        print(f"\nFAILED: {len(all_errors)} broken reference(s).", file=sys.stderr)
        return 1

    print(f"OK: All references verified against {len(valid_ids)} valid TOC IDs.")
    return 0

if __name__ == "__main__":
    sys.exit(main())
