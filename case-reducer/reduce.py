"""Shrink one UTF-8 fixture using a trusted stdin-based reproducer."""
import argparse
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("fixture", type=Path)
parser.add_argument("marker", help="literal diagnostic required in stderr or stdout")
parser.add_argument("command", nargs=argparse.REMAINDER, help="-- COMMAND [ARGS...]")
args = parser.parse_args()
cmd = args.command
if cmd[:1] == ["--"]:
    cmd = cmd[1:]
if not cmd or not args.marker:
    parser.error("supply a diagnostic and a command")
data = args.fixture.read_bytes()
if not 0 < len(data) <= 65536 or b"\0" in data:
    parser.error("use 1–65536 bytes of UTF-8 text without NUL")
data.decode("utf-8")

def reproduce(text):
    run = subprocess.run(cmd, input=text, capture_output=True, timeout=15)
    match = args.marker.encode() in run.stderr or args.marker.encode() in run.stdout
    return run.returncode if match else 0

code = reproduce(data)
if not code:
    sys.exit("Original fixture did not fail with the requested diagnostic")
with TemporaryDirectory() as root:
    def plugin(*words):
        out = subprocess.check_output([os.getenv("KAOS", "kaos"), "plugin", *words],
                                      env=dict(os.environ, KAOS_PLEROMA=root))
        return out.removesuffix(b"\n")

    def run(*words):
        return plugin("run", "case-reducer", *words)

    plugin("install", str(Path(__file__).with_name("manifest.scm")))
    step = run("start", data.decode())
    for _ in range(1000):
        if step == b"done":
            break
        if not step.isdigit():
            sys.exit(step.decode())
        same = reproduce(run("candidate")) == code
        step = run("verdict", step.decode(), "fail" if same else "pass")
    else:
        sys.exit("Stopped at 1000 trials")
    best = run("best")
    if reproduce(best) != code:
        sys.exit("Final input did not reproduce consistently")
    sys.stdout.buffer.write(best)
