const std = @import("std");
const SolveContext = @import("solve.zig").SolveContext;

const day1 = @import("day1.zig");
const day2 = @import("day2.zig");

const Solve = *const fn (SolveContext) anyerror!u64;

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    const args = try init.minimal.args.toSlice(arena);
    if (args.len < 3 or args.len > 4) usage();

    const day = std.fmt.parseInt(u8, args[1], 10) catch usage();
    const part = std.fmt.parseInt(u8, args[2], 10) catch usage();
    if (day == 0 or part < 1 or part > 2) usage();

    const parts: [2]Solve = switch (day) {
        1 => .{ day1.part1, day1.part2 },
        2 => .{ day2.part1, day2.part2 },
        else => {
            std.debug.print("Day {d} is not set up yet.\n", .{day});
            std.process.exit(1);
        },
    };

    const path = if (args.len == 4) args[3] else try std.fmt.allocPrint(arena, "data/day{d}.txt", .{day});
    const input = std.Io.Dir.cwd().readFileAlloc(init.io, path, arena, .unlimited) catch |err| {
        std.debug.print("Could not read {s} ({s}).\n", .{ path, @errorName(err) });
        std.process.exit(1);
    };

    var buffer: [1024]u8 = undefined;
    var stdout: std.Io.File.Writer = .init(.stdout(), init.io, &buffer);
    const solve = parts[part - 1];

    const result = try solve(.{ .input = input, .output = &stdout.interface, .alloc = arena });
    try stdout.interface.print("Result: {d}\n", .{result});
    try stdout.interface.flush();
}

fn usage() noreturn {
    std.debug.print("Usage: zig build run -- <day> <part: 1 or 2> [input-file]\n", .{});
    std.process.exit(1);
}
