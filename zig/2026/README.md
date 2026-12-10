# Advent of zig 2026 :zap:

All commands documented are relative to this directory (`zig/2026`).

The project was initialized with Zig 0.18.0-dev.1452+1261d08ff.

## Build & Run

To build and run the code, provide the day and part (1 or 2) like this:

```sh
zig build
zig build run -- 1 1
```

By default the program will look for data in a `data/` directory relative to this path.
Save your input as `data/dayN.txt`, for example `data/day1.txt` for Day 1.

You can also optionally explicitly define where to read the input from by passing a third argument:

```sh
zig build run -- 1 2 path/to/sample.txt
```
 
Git will ignore the `data/` directory.

## Coding

- To add a day, copy `src/day1.zig` to `src/dayN.zig` and add its two functions to the day switch in `src/main.zig`. Each part receives a `SolveContext` from `src/solve.zig` with the file contents and a writer for its answer.
- If/when you need shared helpers, put them in `src/utils.zig` and import them with `@import("utils.zig")`.
