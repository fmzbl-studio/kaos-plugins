# Cell Studio

Choose one of 256 elementary cellular automata. Each cell sees its left
neighbor, itself and its right neighbor. Together their bits select one
bit of the rule number. Repeat the rule to grow an image from a single dot.
Off-grid neighbors stay at zero.

```sh
kaos plugin install cell-studio/manifest.scm
kaos plugin run cell-studio grow 90 8
kaos plugin set cell-studio live '█'
kaos plugin set cell-studio empty ' '
kaos plugin run cell-studio grow 30 24
kaos plugin reset cell-studio
```

In Plugins choose **Grow a pattern**. Try rules 30, 90 and 110 with the
same 16 generations. Abraxas can call grow too. Use equal-width cell glyphs
and a monospaced font. The maximum image is 47 cells wide by 24 rows.

```text
.......#.......
......#.#......
.....#...#.....
....#.#.#.#....
...#.......#...
..#.#.....#.#..
.#...#...#...#.
#.#.#.#.#.#.#.#
```
