# Invoice review

Submit a reference and a positive integer amount in cents. The plugin passes
the amount through a local Rebis expression and queues an accounting request.
A repeated reference returns the first ID even if the amount changes. Use a
new reference for revisions. Abraxas can look up IDs.

```sh
kaos plugin install invoice-review/manifest.scm
kaos plugin run invoice-review submit INV-7 4200
kaos plugin run invoice-review lookup INV-7
kaos plugin actions invoice-review
```

Inspect the pending message before approval. The accounting connector reads
KAOS_CONNECTOR_ACCOUNTING for delivery. No invoice is paid by this plugin.
