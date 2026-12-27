#!/usr/bin/env python3
"""Print a volume's drafted files or title from spec/toc-master.yaml.

Usage: toc_query.py {files|title} <volume-number>
"""

import sys
from pathlib import Path

import yaml

TOC_PATH = Path("spec/toc-master.yaml")


def main() -> int:
    if len(sys.argv) != 3 or sys.argv[1] not in ("files", "title"):
        print(__doc__, file=sys.stderr)
        return 2

    number = int(sys.argv[2])
    toc = yaml.safe_load(TOC_PATH.read_text(encoding="utf-8"))
    vol = next(v for v in toc["volumes"] if v["volume"] == number)

    if sys.argv[1] == "title":
        print(f"Volume {number}: {vol['title']}")
        return 0

    paths = [
        Path("content") / vol["slug"] / part["slug"] / sub["file"]
        for part in vol["parts"]
        for sub in part["subsections"]
    ]
    drafted = [str(p) for p in paths if p.exists()]
    missing = len(paths) - len(drafted)
    if missing:
        print(
            f"[vol{number}] Note: {missing} subsection(s) not yet drafted — "
            f"compiling {len(drafted)} existing file(s).",
            file=sys.stderr,
        )
    print(" ".join(drafted))
    return 0


if __name__ == "__main__":
    sys.exit(main())
