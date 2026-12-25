#!/usr/bin/env python3
"""Enforce strict SI-only units across DRAFT v1.1 Markdown files."""

import re
import sys
from pathlib import Path

TARGET_DIRS = [Path("content"), Path("frontmatter")]

# Unambiguous banned unit words/acronyms (case-insensitive)
BANNED_WORDS = re.compile(
    r"\b(inch|inches|foot|feet|yard|yards|mile|miles|pound|pounds|"
    r"ounce|ounces|gallon|gallons|quart|quarts|pint|pints|fahrenheit|"
    r"psi|psig|psia|btu|mph|cfm|awg|swg|bwg)\b",
    re.IGNORECASE,
)

# Short abbreviations only flagged when preceded by a number (e.g., "12 ft", "5in")
BANNED_NUMERIC_ABBREVS = re.compile(
    r"\b\d+(?:[.,]\d+)?\s*(?:in\.?|ft\.?|yd\.?|mi\.?|lbs?\.?|oz\.?|gal\.?|qt\.?|pt\.?|hp|°F|degF)\b"
)

def scan_file(path: Path) -> list[str]:
    errors = []
    lines = path.read_text(encoding="utf-8").splitlines()
    for lineno, line in enumerate(lines, start=1):
        # Allow explicit meta-discussion of the rule inside HTML comments
        clean_line = re.sub(r"<!--.*?-->", "", line)
        for pattern in (BANNED_WORDS, BANNED_NUMERIC_ABBREVS):
            for match in pattern.finditer(clean_line):
                errors.append(
                    f"{path}:{lineno}: Non-SI unit detected -> '{match.group(0)}'"
                )
    return errors

def main() -> int:
    all_errors = []
    for base in TARGET_DIRS:
        if not base.exists():
            continue
        for md_file in sorted(base.rglob("*.md")):
            all_errors.extend(scan_file(md_file))

    if all_errors:
        print("\n".join(all_errors), file=sys.stderr)
        print(f"\nFAILED: {len(all_errors)} non-SI unit violation(s).", file=sys.stderr)
        return 1

    print("OK: All checked files are strictly SI-only.")
    return 0

if __name__ == "__main__":
    sys.exit(main())
