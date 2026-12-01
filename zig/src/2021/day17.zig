const std = @import("std");
const mem = std.mem;
const expect = std.testing.expect;
const print = std.debug.print;
const ArrayList = std.ArrayList;

const Sol = struct { p1: i32 = 0, p2: i32 = 0 }; // change to []u8 if needed
const input: []const u8 = @embedFile("day17.txt");

fn day17(str: []const u8, allocator: mem.Allocator) !Sol {
    _ = allocator;
    _ = str;

    return .{};
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    var arena = init.arena;
    // var gpa = init.gpa;
    const allocator = arena.allocator();

    try std.Io.File.stdout().writeStreamingAll(init.io, "Input:\n");
    print("{s}\n", .{input});

    const start = std.Io.Clock.now(.real, io);
    const sol = try day17(input, allocator);
    const end = std.Io.Clock.now(.real, io);
    const elapsed = end.nanoseconds - start.nanoseconds;

    print("Solutions: {} {}\n", sol);
    print("Elapsed: {}ns", .{elapsed});
}

const test_alloc = std.testing.allocator;

test "examples" {
    try expect((try day17("abc", test_alloc)).p1 != 0);
    try expect((try day17("abc", test_alloc)).p2 != 0);
}

test "answers" {
    try expect((try day17(input, test_alloc)).p1 != 0);
    try expect((try day17(input, test_alloc)).p2 != 0);
}
