const std = @import("std");
const SolveContext = @import("solve.zig").SolveContext;

const Counter = std.AutoHashMapUnmanaged(u8, usize);

fn calculateDistance(input: []const u8) u64 {
    // the waypoint is a fixed pattern sequence
    const waypoints = "roygbv";

    // the total robot distance traversed
    var distance: u64 = 0;

    // advance through each character in the "program" (ie: the input)
    const program = std.mem.trim(u8, input, &std.ascii.whitespace);

    for (program) |color| {
        while (true) {
            // advance the waypoint index pointer until we find the waypoint that matches the current color
            // note: we always begin by advancing one step forward on each loop to prevent us from accidentally
            // skipping colors in the input that repeat multiple times in a row
            distance += 1;
            const i = @mod(distance, 6);
            const c = waypoints[i];

            // std.debug.print("[color: {c}] vs [{c}] (i = {d}) distance: {d}\n", .{ color, c, i, distance });

            if (c == color) break;
        }
    }

    return @as(u64, distance);
}

pub fn part1(ctx: SolveContext) !u64 {
    return calculateDistance(ctx.input);
}

pub fn part2(ctx: SolveContext) !u64 {
    // The solution to this part mostly depends on the following realization:
    // at any given "waypoint index", the furthest color away will always be
    // one index to the left (with wraparound) of the current one. for example:
    //
    // r o y g b v
    // ^ 1 2 3 4 5  -> furthest: v
    //
    // r o y g b v
    // 1 2 3 4 5 ^  -> furthest: b
    //
    // r o y g b v
    // 2 3 4 5 ^ 1  -> furthest: g
    //
    // r o y g b v
    // 3 4 5 ^ 1 2  -> furthest: y
    //
    // r o y g b v
    // 4 5 ^ 1 2 3  -> furthest: o
    //
    // r o y g b v
    //   ^          -> final, no more characters left
    //
    // Since we must always start the waypoint index on red,
    // the optimal algorithm to rearange the program is simply:
    // 1. collect every color in the program and count each color frequency
    // 2. arrange every color together in this precedence: r, v, b, g, y, o
    // 3. assemble the new program
    // 4. compute the distance using part 1's function

    var counter: Counter = .empty;
    defer counter.deinit(ctx.alloc);

    const original = std.mem.trim(u8, ctx.input, &std.ascii.whitespace);

    for (original) |char| {
        const entry = try counter.getOrPut(ctx.alloc, char);

        if (entry.found_existing) {
            entry.value_ptr.* += 1;
        } else {
            entry.value_ptr.* = 1;
        }
    }

    // It would be most performant here to use a buffer with @memset because we know the final length of the `program`,
    // but for readability/simplicity we're just going to do a dumb string builder approach:

    var final: std.ArrayList(u8) = .empty;
    defer final.deinit(ctx.alloc);

    // we *can* however preallocate its capacity in a simple way:
    try final.ensureTotalCapacity(ctx.alloc, original.len);

    for ("rvbgyo") |color| {
        // this color may not be present in the input program
        const count = counter.get(color) orelse continue;

        // We need `count` of the `color` as we build our string (ie: the program).
        try final.appendNTimes(ctx.alloc, color, count);
    }

    // std.debug.print("Final: {s}\n", .{final.items});

    // finally compute the distance of the newly computed program sequence:
    return calculateDistance(final.items);
}

test "part 1.1" {
    var buf: [32]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);

    const input = "obbvb";

    const ctx: SolveContext = .{
        .input = input,
        .output = &writer,
        .alloc = std.testing.allocator,
    };

    const result = try part1(ctx);
    std.debug.print("Part 1.1: {d}\n", .{result});

    try std.testing.expectEqual(16, result);
}

test "part 1.2" {
    var buf: [32]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);

    const input = "roygbv";

    const ctx: SolveContext = .{
        .input = input,
        .output = &writer,
        .alloc = std.testing.allocator,
    };

    const result = try part1(ctx);
    std.debug.print("Part 1.2: {d}\n", .{result});

    try std.testing.expectEqual(11, result);
}

test "part 1.3" {
    var buf: [32]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);

    const input = "vbgyor";

    const ctx: SolveContext = .{
        .input = input,
        .output = &writer,
        .alloc = std.testing.allocator,
    };

    const result = try part1(ctx);
    std.debug.print("Part 1.3: {d}\n", .{result});

    try std.testing.expectEqual(30, result);
}

test "part 1.4" {
    var buf: [32]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);

    const input = "vvvvvv";

    const ctx: SolveContext = .{
        .input = input,
        .output = &writer,
        .alloc = std.testing.allocator,
    };

    const result = try part1(ctx);
    std.debug.print("Part 1.4: {d}\n", .{result});

    try std.testing.expectEqual(35, result);
}

test "part 2.1" {
    var buf: [32]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);

    const input = "rybryb";

    const ctx: SolveContext = .{
        .input = input,
        .output = &writer,
        .alloc = std.testing.allocator,
    };

    const result = try part2(ctx);
    std.debug.print("Part 2.1: {d}\n", .{result});

    try std.testing.expectEqual(32, result);
}
