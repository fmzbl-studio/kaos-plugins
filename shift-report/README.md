# Shift report

Emit on-complete from an existing job runner or use the completion form.
The first schedule check is due immediately. Later checks queue a report
after 86400 seconds if there is new work. Each event increments the count.

```sh
kaos plugin install shift-report/manifest.scm
kaos plugin set shift-report team Dispatch
kaos plugin emit on-complete packing
kaos plugin emit on-complete delivery
kaos plugin tick
kaos plugin actions shift-report
```

Queueing resets the counter. Inspect reports in Plugins before sending.
Configure KAOS_CONNECTOR_REPORTS in the host environment for HTTPS delivery.
