# Case Reducer

Minimize a failing text fixture. Start from an input known to reproduce a
failure. Each trial removes a contiguous block of lines. Keep the deletion
when the same failure remains. Otherwise test the next block and eventually
shrink the block size to one line. The result is locally minimal under
single-line deletion when the reproducer is deterministic.

## In Kaos

```sh
kaos plugin install case-reducer/manifest.scm
kaos plugin run case-reducer start "$(cat case-reducer/input.txt)"
kaos plugin run case-reducer status
kaos plugin run case-reducer candidate
```

The first candidate is empty. Run your reproducer on it. Use
`kaos plugin run case-reducer verdict 1 pass` with the actual step number.
Use fail only for the target failure. Repeat with the next step and candidate.
A stale step is rejected. On done, read `kaos plugin run case-reducer best`.
Abraxas can read status, candidate and best and record verdicts.
Starting a new reduction replaces the current one. State is local plaintext.
Use one installation per simultaneous reduction.

## Automatic trials

The optional Python 3.9+ helper passes candidates over stdin to an explicit
command in your current directory. Use a trusted, repeatable program with
no destructive side effects. The command can run up to 1000 trials plus
the initial and final checks. Each run has a 15-second timeout. No shell
is inserted. The original exit code and a diagnostic substring in stdout
or stderr must recur. The plugin uses a temporary registry.

```sh
python3 case-reducer/reduce.py case-reducer/input.txt mismatch -- \
  python3 -c 'import sys; s=sys.stdin.read(); sys.exit("mismatch" if "OPEN" in s and "CLOSE" in s else 0)'
```

The output matches expected.txt. Use a separate output path to preserve
the original. The helper preserves trailing newlines and handles UTF-8
without NUL up to 64 KiB, subject to the platform argument limit and the
hook time budget. Unlike the helper, shell command substitution strips
trailing newlines. A very long fixture or slow command can exceed the limits.
