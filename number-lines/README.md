# number-lines

Number each input line from one. A private in-memory record tracks lines for one invocation.

Ships enabled in Kaos. Use `kaos plugin restore-defaults` to bring back removed defaults.

Run from this folder.

```sh
kaos plugin check manifest.scm
kaos plugin pipe number-lines run < input.txt
```

See [API 1](../PLUGINS.md) and the input and expected output fixtures.
