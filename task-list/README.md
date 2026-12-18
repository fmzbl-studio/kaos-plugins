# task-list

Print unchecked Markdown tasks and omit completed items. Use a dash or an asterisk at the beginning of the line.

Ships enabled in Kaos. Use `kaos plugin restore-defaults` to bring back removed defaults.

Run from this folder.

```sh
kaos plugin check manifest.scm
kaos plugin pipe task-list run < input.txt
```

See [API 1](../PLUGINS.md) and the input and expected output fixtures.
