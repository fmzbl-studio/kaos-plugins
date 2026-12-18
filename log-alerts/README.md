# log-alerts

Report lines starting with ERROR and ignore other output. The on-build hook also formats project and status arguments.

Ships enabled in Kaos. Use `kaos plugin restore-defaults` to bring back removed defaults.

Run from this folder.

```sh
kaos plugin check manifest.scm
kaos plugin pipe log-alerts run < input.txt
```

See [API 1](../PLUGINS.md) and the input and expected output fixtures.
