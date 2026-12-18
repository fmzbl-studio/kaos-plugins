"""Report local Cargo dependents without installing the plugin."""
import json
import os
from pathlib import Path
import subprocess
import sys

if len(sys.argv) != 2:
    sys.exit("Usage: python3 cargo-impact.py CHANGED_PACKAGE")
data = json.loads(subprocess.check_output([
    "cargo", "metadata", "--offline", "--locked", "--no-deps", "--format-version=1"
]))
members = {p["name"]: p for p in data["packages"] if p["id"] in data["workspace_members"]}
changed = sys.argv[1]
if changed not in members:
    sys.exit("Unknown workspace package. Choose from " + ", ".join(sorted(members)))
edges = sorted({
    p["name"] + " " + d["name"]
    for p in members.values() for d in p["dependencies"]
    if d["name"] in members and d.get("path") and
    Path(d["path"]).resolve() == Path(members[d["name"]]["manifest_path"]).parent.resolve()
})
subprocess.run([os.getenv("KAOS", "kaos"), "plugin", "try",
                str(Path(__file__).with_name("manifest.scm")), "trace", changed,
                "\n".join(edges)], check=True)
