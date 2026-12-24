#!/usr/bin/env python3
"""Lists the texts of the last build that have no English translation.

The compiler writes every text it finds in the code to .stringsdata files; this compares them
with the two string catalogs. Usage: scripts/check-translations.py <DerivedData folder>
"""
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
CATALOGS = {
    "GameboxdWidgetExtension": ROOT / "GameboxdWidget/Localizable.xcstrings",
    "Gameboxd": ROOT / "Gameboxd/Localizable.xcstrings",
}


def has_words(key):
    return re.search(r"[^\W\d_]", re.sub(r"%(\d+\$)?(lld|lf|@|%|[a-z]+)", "", key))


def used_texts(derived_data, target):
    texts = set()
    for file in pathlib.Path(derived_data).expanduser().glob(f"**/{target}.build/Objects-normal/**/*.stringsdata"):
        for entry in json.loads(file.read_text()).get("tables", {}).get("Localizable", []):
            texts.add(entry["key"])
    return texts


failed = False
for target, path in CATALOGS.items():
    strings = json.loads(path.read_text())["strings"]
    used = used_texts(sys.argv[1], target)
    if not used:
        print(f"::error::{target}: no .stringsdata found, build the app first")
        failed = True
        continue
    missing = sorted(k for k in used if has_words(k) and "en" not in strings.get(k, {}).get("localizations", {}))
    unused = sorted(k for k, v in strings.items() if k not in used and v.get("extractionState") != "manual")
    print(f"{target}: {len(used)} texts, {len(missing)} without English")
    for key in missing:
        print(f"::error::No English translation in {path.name}: {json.dumps(key, ensure_ascii=False)}")
    for key in unused:
        print(f"  not in the code any more: {json.dumps(key, ensure_ascii=False)}")
    failed = failed or bool(missing)
sys.exit(failed)
