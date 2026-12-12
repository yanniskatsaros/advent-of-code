const std = @import("std");
const SolveContext = @import("solve.zig").SolveContext;

pub fn part1(ctx: SolveContext) !u64 {
    // the waypoint is a fixed pattern sequence
    const waypoints = "roygbv";

    // the total robot distance traversed
    var distance: u64 = 0;

    // advance through each character in the "program" (ie: the input)
    const program = std.mem.trim(u8, ctx.input, &std.ascii.whitespace);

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

pub fn part2(ctx: SolveContext) !u64 {
    _ = ctx;
    return error.NotImplemented;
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

test "part 2" {
    // var buf: [32]u8 = undefined;
    // var writer: std.Io.Writer = .fixed(&buf);

    // const input = "obbvb";

    // const ctx: SolveContext = .{
    //     .input = input,
    //     .output = &writer,
    //     .alloc = std.testing.allocator,
    // };

    // const result = try part1(ctx);
    // std.debug.print("Part 1: {d}\n", .{result});

    // try std.testing.expectEqual(16, result);
}
