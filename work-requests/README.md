# Work requests

Turn a request into a proposed Kaos run. Change the prefix in Plugins to
match the team's instructions. Abraxas can use the draft tool. The argument
is quoted as a single Rebis prompt and encoded in JSON.

```sh
kaos plugin install work-requests/manifest.scm
kaos plugin run work-requests draft 'Review the delivery plan'
kaos plugin actions work-requests
```

Review the prompt in Plugins. Approval and running the reviewed operation
are separate steps. Executing the run can incur model costs.
