# Test Shards

Plan 1–32 CI workers using measured durations. Provide one line per test
with a positive integer duration in milliseconds, a space and a test name.
Test names may contain spaces. Use LF line endings.

```sh
kaos plugin try test-shards/manifest.scm plan 2 "$(cat test-shards/input.txt)"
```

The sample's total is 1100 ms. Worker 1 gets 600 ms and worker 2 gets 500 ms.
Jobs are sorted longest first. Equal durations preserve input order. Each
job goes to the worker with the least assigned time, breaking ties by
worker number. Repeated rows represent separate jobs. An unused worker
has a zero load.

Use a recent successful run for timings. This is a heuristic for independent
tests with comparable workers. Shared setup and contention can change actual
times. It returns a plan and never executes test names. For large suites
plan groups of tests together to keep inputs and runtime bounded.
