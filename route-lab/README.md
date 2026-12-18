# Route Lab

Give a dispatcher up to six stops and find the shortest round trip on a
grid. Each address is one column A–J and one row 0–9. Enter the stops in a
single string with no separators. Repeated stops at one address collapse
into one visit. Distances count horizontal and vertical blocks.

```sh
kaos plugin install route-lab/manifest.scm
kaos plugin run route-lab solve A1 J1A9J9
```

The listed order takes 52 blocks. Route Lab finds a 34-block trip.
Inside Plugins choose **Find shortest round trip**. Abraxas can call solve
with the same two arguments.

The recursive search keeps the shortest complete route it has seen and
abandons branches that cannot improve it. The first optimum wins ties.
The six-stop bound keeps factorial search small. This grid ignores traffic,
obstacles and one-way roads. No network, model or map service is involved.
