# Kaos plugins

Browse the [plugin catalog](https://github.com/fmzbl-studio/kaos-plugins) for source files and test fixtures.

Open **Activity → Plugins** or search for **Plugins** in the command palette.
Choose a plugin, select a hook, enter arguments and run it. For a single
argument you can paste several lines and run the hook once per line.
The same page reviews a local file before installation, shows source and
capabilities, and lets you disable, remove or restore plugins.

## Try the included plugins

These commands run locally without a model or account.

```sh
kaos plugin list
printf 'ready\nERROR disk full\n' | kaos plugin pipe log-alerts run
printf '%s\n' '- [ ] Review logs' '- [x] Done' | kaos plugin pipe task-list run
printf 'alpha\nbeta\n' | kaos plugin pipe number-lines run
kaos plugin emit on-build kaos passed
```

The first filter prints `Investigate: disk full`. The second extracts
`Review logs`. The third numbers the lines starting at 1. The last command
sends a custom event to every enabled subscriber in installation-name order.
The log plugin prints `kaos build passed`. Your build script supplies the event.

## One expression is a plugin

```scheme
(plugin "shout" (hook run (text) (-> text string-upcase)))
```

The source is the execution plan. A hook takes values and returns a value.
The host chooses when to run it and where its result goes. Only declare
capabilities for host operations the program actually uses.

As in Rebis, `->` passes each result forward. In a Scheme hook each
stage is a unary procedure. For example, the number-lines plugin routes
one line through the record, converts its zero-based ID to a line number
and renders it. The append happens once.

```scheme
(plugin "number-lines"
  (capability record-write)
  (hook run (line)
    (define (one-based n) (+ n 1))
    (string-append (-> line kaos/append one-based number->string) " " line)))
```

## Write a plugin

```sh
kaos plugin new greet
```

Edit `greet.scm` to contain this single Scheme form.

```scheme
(plugin "greet"
  (hook run (name) (string-append "Hello, " name))
  (hook on-build (project result)
    (if (string=? result "failed") (string-append "Review " project) "OK")))
```

```sh
kaos plugin check greet.scm
kaos plugin try greet.scm run Ada
kaos plugin install greet.scm
kaos plugin run greet run Ada
kaos plugin disable greet
kaos plugin enable greet
kaos plugin remove greet
```

The source file is the package. Check and install compile the hooks.
Use try for behavioral checks. Install refuses to overwrite an existing
name. Keep your original file, test edits and remove the old copy before
installing the revision. Installation uses the active Pleroma, including
the project chosen by `KAOS_PLEROMA`. A local installation lives at
`<universe>/plugins/<name>/manifest.rebis`, retaining the legacy filename.
Bundled sources are embedded in Kaos. A local copy takes precedence.
Disable and removal persist per Pleroma. `kaos plugin restore-defaults`
restores removed bundled plugins and enables disabled bundled plugins.

## API 1

Use ASCII letters, digits, underscores and hyphens for names. Begin with
a letter or digit. Each manifest declares at least one unique hook with
distinct parameters and one or more body expressions. Version 1 is the default.
Use `(api 1)` to declare it explicitly. Each hook returns its final value.

Kaos targets a portable subset of [R7RS-small](https://standards.scheme.org/official/r7rs.pdf).
Use integers, strings, booleans, symbols, lists and immutable vectors at
the boundary. Use `if`, `cond`, `begin`, `and`, `or`, `let`, `lambda`,
local definitions and quotation. See [procedures.txt](procedures.txt) for the primitive
list. The base library also provides unary `map`, `filter` and `vector->list`.
Avoid implementation-specific modules. The host passes text as data,
including text that resembles source code. Strings print literally and
other values print as Scheme data. Pipe mode drops #f, reuses the same
instance until EOF and stops on the first error.

| Declaration | Operations |
| --- | --- |
| None | Pure computation and `(kaos/say value)` for written Scheme text |
| `(capability record-read)` | `(kaos/lines)`, `(kaos/line id)`, `(kaos/recall topic limit budget)` |
| `(capability record-write)` | `(kaos/append text)` returns the first added zero-based line ID |

Each instance has a private record. CLI invocations start empty. The Rust
host can supply a record and inspect append and denial audit entries.
Treat plugins as trusted local code. The runtime limits the procedures
it registers but shares the process and has no hard CPU or memory quota.
An infinite hook can stall its caller. Review source before installing,
especially policies used by the dispatcher.

## Dispatch policy

`gate-dispatch (charge)` runs before claiming queued work, even with no
balance. `gate-charge (charge remaining)` additionally needs a known balance
in cents from `KAOS_CREDIT_REMAINING_CENTS` or the universe's
`credits.json` field `remaining_cents`. A missing balance skips that hook.
The CLI and UI convert its second argument to nonnegative integer cents.

Return a string or symbol. The strictest decision wins across enabled
policies. `allow` permits normal work, `plan` limits work to high priority,
direct or Abraxas requests, and `deny` leaves it queued. Invalid policies,
unrecognized decisions and malformed configured balances block the claim.
Disable a broken plugin to isolate it. The optional credit-budget example
keeps limits in a Scheme let expression. Test the boundaries before installing.
No default plugin changes dispatch or spends money.
