#!/usr/bin/env python3
"""Ensure every [FACT] block has a source citation comment."""

import argparse
import re
import sys
from pathlib import Path

CONTENT_DIR = Path("content")
FACT_TAG = re.compile(r"\[FACT\]")
SOURCE_COMMENT = re.compile(r"<!--\s*source:\s*(.+?)\s*-->", re.IGNORECASE)

def scan_file(path: Path, strict: bool) -> list[str]:
    errors = []
    lines = path.read_text(encoding="utf-8").splitlines()

    for idx, line in enumerate(lines):
        if not FACT_TAG.search(line):
            continue

        # Look for <!-- source: ... --> on this line or within the next 3 lines
        window = "\n".join(lines[idx : idx + 4])
        match = SOURCE_COMMENT.search(window)

        if not match:
            errors.append(
                f"{path}:{idx + 1}: [FACT] block missing '<!-- source: ... -->' citation."
            )
        elif strict and "NEEDS_VERIFICATION" in match.group(1).upper():
            errors.append(
                f"{path}:{idx + 1}: [FACT] still marked NEEDS_VERIFICATION (--strict mode)."
            )

    return errors

def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--strict",
        action="store_true",
        help="Fail if any [FACT] source is still marked NEEDS_VERIFICATION.",
    )
    args = parser.parse_args()

    all_errors = []
    if CONTENT_DIR.exists():
        for md_file in sorted(CONTENT_DIR.rglob("*.md")):
            all_errors.extend(scan_file(md_file, strict=args.strict))

    if all_errors:
        print("\n".join(all_errors), file=sys.stderr)
        print(f"\nFAILED: {len(all_errors)} [FACT] audit issue(s).", file=sys.stderr)
        return 1

    mode = "strict" if args.strict else "draft"
    print(f"OK: All [FACT] blocks passed ({mode} mode).")
    return 0

if __name__ == "__main__":
    sys.exit(main())
