const std = @import("std");
const SolveContext = @import("solve.zig").SolveContext;

const Item = struct {
    id: u64 = 0,
    count: usize = 0,
};

pub fn part1(ctx: SolveContext) !u64 {
    var counter: std.AutoHashMapUnmanaged(u64, usize) = .empty;
    defer counter.deinit(ctx.alloc);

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

    // high -> low, ie: [1st, 2nd, 3rd]
    var top: [3]Item = @splat(.{});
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
    try ctx.output.writeAll("Day 1, part 2 is not implemented yet.\n");
    return error.NotImplemented;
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
