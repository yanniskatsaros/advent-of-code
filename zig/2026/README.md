# Advent of Code 2026 in Zig

Run these commands from `zig/2026`. The project was initialized with Zig 0.18.0-dev.1452+1261d08ff.

```sh
zig build
zig build run -- 1 1
zig build run -- 1 2 path/to/sample.txt
```

Save your input as `data/dayN.txt`, for example `data/day1.txt` for Day 1. Pass a third argument to use a different file. Git ignores the `data/` directory.

Day 1 contains placeholders for both parts. To add a day, copy `src/day1.zig` to `src/dayN.zig` and add its two functions to the day switch in `src/main.zig`. Each part receives the file contents and a writer for its answer. When you need shared helpers, put them in `src/utils.zig` and import them with `@import("utils.zig")`.
