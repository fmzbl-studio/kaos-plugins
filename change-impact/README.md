# Change Impact

Which packages could be affected by a change? Supply a starting package and
one pair per line. The first name consumes the second. Separate names with
one ASCII space and use LF line endings. Blank lines are ignored.

```sh
kaos plugin try change-impact/manifest.scm trace core "$(cat change-impact/input.txt)"
```

Breadth-first traversal handles cycles and duplicate paths. The first shortest
explanation wins ties. A starting node with no dependents appears alone.
Each arrow points from dependency to consumer. The input describes the graph
to check. The plugin does not scan your filesystem.

## Cargo workspaces

From the target workspace use Python 3.9+ and Cargo with a current lockfile.

```sh
python3 /path/to/kaos-plugins/change-impact/cargo-impact.py kaos-plugin
```

Replace kaos-plugin with a package in that workspace. The helper calls
`cargo metadata --offline --locked --no-deps`, collects path dependencies
within the workspace, and runs the adjacent manifest with `kaos plugin try`.
It includes optional, development, build and platform-specific edges even
when a particular build skips them. Use the report to select tests for
review. Runtime dependencies and generated code may require additional tests.
For very large graphs, limit input to one subsystem to fit hook time and
command-line argument limits.
