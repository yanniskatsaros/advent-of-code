const std = @import("std");
const SolveContext = @import("solve.zig").SolveContext;

const Item = struct {
    id: u64,
    count: usize,
};

const Counter = std.AutoHashMapUnmanaged(u64, usize);

fn countItems(ctx: *const SolveContext, counter: *Counter) !void {
    var lines = std.mem.splitScalar(u8, ctx.input, '\n');

    while (lines.next()) |raw| {
        // strip any leading/trailing whitespace prior to parsing
        const line = std.mem.trim(u8, raw, " \r\t");

        // ignore empty lines
        if (std.mem.eql(u8, line, "")) continue;

        const k = try std.fmt.parseInt(u64, line, 10);

        const entry = try counter.getOrPut(ctx.alloc, k);

        if (!entry.found_existing) {
            entry.value_ptr.* = 0;
        }

        entry.value_ptr.* += 1;
    }
}

pub fn part1(ctx: SolveContext) !u64 {
    var counter: Counter = .empty;
    defer counter.deinit(ctx.alloc);

    try countItems(&ctx, &counter);

    // high -> low, ie: [1st, 2nd, 3rd]
    var top: [3]Item = @splat(.{
        .id = 0,
        .count = 0,
    });
    var iter = counter.iterator();

    while (iter.next()) |kv| {
        const item = Item{
            .id = kv.key_ptr.*,
            .count = kv.value_ptr.*,
        };

        if (item.count > top[0].count) {
            top[2] = top[1];
            top[1] = top[0];
            top[0] = item;
        } else if (item.count > top[1].count) {
            top[2] = top[1];
            top[1] = item;
        } else if (item.count > top[2].count) {
            top[2] = item;
        }
    }

    return top[0].id * top[1].id * top[2].id;
}

pub fn part2(ctx: SolveContext) !u64 {
    var counter: Counter = .empty;
    defer counter.deinit(ctx.alloc);

    try countItems(&ctx, &counter);

    // low -> high, ie: [1st, 2nd, 3rd]
    var low: [3]Item = @splat(.{
        .id = 0,
        .count = std.math.maxInt(usize),
    });
    var iter = counter.iterator();

    while (iter.next()) |kv| {
        const item = Item{
            .id = kv.key_ptr.*,
            .count = kv.value_ptr.*,
        };

        if (item.count < low[0].count) {
            low[2] = low[1];
            low[1] = low[0];
            low[0] = item;
        } else if (item.count < low[1].count) {
            low[2] = low[1];
            low[1] = item;
        } else if (item.count < low[2].count) {
            low[2] = item;
        }
    }

    return low[0].id * low[1].id * low[2].id;
}

test "part 1" {
    var buf: [32]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);

    const input =
        \\57
        \\57
        \\55
        \\57
        \\76
        \\78
        \\57
        \\45
        \\43
        \\78
        \\43
        \\76
        \\43
        \\78
        \\57
        \\45
        \\57
        \\76
        \\43
        \\43
        \\76
    ;

    const ctx: SolveContext = .{
        .input = input,
        .output = &writer,
        .alloc = std.testing.allocator,
    };

    const result = try part1(ctx);
    std.debug.print("Part 1: {d}\n", .{result});

    try std.testing.expectEqual(186276, result);
}

test "part 2" {
    var buf: [32]u8 = undefined;
    var writer: std.Io.Writer = .fixed(&buf);

    const input =
        \\57
        \\57
        \\55
        \\57
        \\76
        \\78
        \\57
        \\45
        \\43
        \\78
        \\43
        \\76
        \\43
        \\78
        \\57
        \\45
        \\57
        \\76
        \\43
        \\43
        \\76
    ;

    const ctx: SolveContext = .{
        .input = input,
        .output = &writer,
        .alloc = std.testing.allocator,
    };

    const result = try part2(ctx);
    std.debug.print("Part 2: {d}\n", .{result});

    try std.testing.expectEqual(193050, result);
}
