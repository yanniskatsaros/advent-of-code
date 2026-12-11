const std = @import("std");

pub const SolveContext = struct {
    input: []const u8,
    output: *std.Io.Writer,
    alloc: std.mem.Allocator,
};
