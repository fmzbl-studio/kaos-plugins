# Commit Check

[Build this plugin step by step](../PLUGIN_WORKSHOP.md). Set a literal
case-sensitive prefix and a positive character limit for Git titles.
Defaults allow any prefix and up to 72 characters. The form, CLI and Abraxas
tool all call the same check. A prefix checks the start of the text only.

From the catalog root, in the project registry you want to use, run

```sh
kaos plugin install commit-check/manifest.scm
kaos plugin set commit-check prefix APP-
kaos plugin set commit-check limit 20
kaos plugin run commit-check check 'APP-42 Fix login'
kaos plugin pipe commit-check check < commit-check/input.txt
```

The four fixture results are in expected.txt. Reset with
`kaos plugin reset commit-check`. A correction is a normal result. The
[optional Git adapter](commit-msg) reads a commit message file and exits
unsuccessfully unless the answer is OK. It requires an enabled installation
and a working Kaos executable. See [Connect Git](../PLUGIN_WORKSHOP.md#connect-git)
before adding it to a repository.
