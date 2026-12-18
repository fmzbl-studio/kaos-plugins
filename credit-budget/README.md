# credit-budget

Optional dispatch policy. Under 200 cents it denies new work. From 200 through 1499 cents it allows priority work only. Adjust both limits in the manifest. A missing balance skips this policy.

Opt in with `kaos plugin install manifest.scm` after reviewing the policy.

Run from this folder.

```sh
kaos plugin check manifest.scm
kaos plugin try manifest.scm gate-charge example 200
```

See [API 1](../PLUGINS.md) and the input and expected output fixtures.
