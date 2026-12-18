# Kaos plugins

Small Scheme programs for the [Kaos](https://github.com/fmzbl-studio/kaos) Plugins page and CLI. Each folder contains a self-contained manifest, instructions and input/output fixtures. Requires a Kaos build with plugin API 1.

| Plugin | What it does | Availability |
| --- | --- | --- |
| [Log alerts](log-alerts/) | Extract error lines and format build events | Bundled |
| [Task list](task-list/) | Extract open Markdown checklist items | Bundled |
| [Number lines](number-lines/) | Number a stream from one | Bundled |
| [Credit budget](credit-budget/) | Gate queued work using remaining credit | Opt-in |

Open Plugins in Kaos or run these commands from the repository root.

```sh
kaos plugin list
kaos plugin pipe task-list run < task-list/input.txt
kaos plugin try credit-budget/manifest.scm gate-charge example 200
./test.sh
```

Set KAOS to an absolute executable path to test a local build. Tests use a disposable Pleroma. To customize a bundled plugin, copy its manifest, change the declared name, run `kaos plugin check FILE` and install with `kaos plugin install FILE`. No compiler or package manager is required for plugin authors.

[API and author guide](PLUGINS.md) · [Scheme base library](base.scm) · [Primitive procedures](procedures.txt) · [GPL v3 or later](LICENSE)
