# Kaos plugins

[Build your first plugin](PLUGIN_WORKSHOP.md) · [API reference](PLUGINS.md)

Small Scheme programs for the [Kaos](https://github.com/fmzbl-studio/kaos) Plugins page and CLI. Each folder contains a self-contained manifest, instructions and input/output fixtures. Requires a Kaos build with plugin API 1.

| Plugin | What it does | Availability |
| --- | --- | --- |
| [Log alerts](log-alerts/) | Extract error lines and format build events | Bundled |
| [Task list](task-list/) | Extract open Markdown checklist items | Bundled |
| [Number lines](number-lines/) | Number a stream from one | Bundled |
| [Commit Check](commit-check/) | Apply a custom Git title prefix and length limit | Opt-in |
| [Change Impact](change-impact/) | Trace packages to retest through their dependencies | Opt-in |
| [Test Shards](test-shards/) | Plan balanced CI workers from measured test times | Opt-in |
| [Case Reducer](case-reducer/) | Minimize a failing text fixture | Opt-in |
| [Credit budget](credit-budget/) | Gate queued work using remaining credit | Opt-in |
| [Route Lab](route-lab/) | Search up to 720 delivery orders for a shortest round trip | Opt-in |
| [Cell Studio](cell-studio/) | Grow images from any of 256 cellular automaton rules | Opt-in |
| [Incident Desk](incident-desk/) | Deduplicate alerts and draft investigations with Abraxas | Opt-in |
| [Invoice review](invoice-review/) | Queue one accounting request per invoice reference | Opt-in |
| [Work requests](work-requests/) | Draft a Kaos run for human review | Opt-in |
| [Shift report](shift-report/) | Accumulate completed jobs and schedule reports | Opt-in |

Open **Plugins → Explore examples** in Kaos to review the eleven opt-in examples offline. You can also run these commands from the repository root.

```sh
kaos plugin list
kaos plugin pipe task-list run < task-list/input.txt
kaos plugin try credit-budget/manifest.scm gate-charge example 200
./test.sh
```

Set KAOS to an absolute executable path to test a local build. Tests use a disposable Pleroma. To customize a bundled plugin, copy its manifest, change the declared name, run `kaos plugin check FILE` and install with `kaos plugin install FILE`. No compiler or package manager is required for plugin authors.

[API and author guide](PLUGINS.md) · [Scheme base library](base.scm) · [Primitive procedures](procedures.txt) · [GPL v3 or later](LICENSE)
