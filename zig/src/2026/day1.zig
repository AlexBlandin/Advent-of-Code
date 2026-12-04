const std = @import("std");
const mem = std.mem;
const expect = std.testing.expect;
const print = std.debug.print;
const ArrayList = std.ArrayList;

const Sol = struct { p1: i32 = 0, p2: i32 = 0 }; // change to []u8 if needed
const input: []const u8 = @embedFile("day1.txt");
const example =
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

fn day1(str: []const u8, allocator: mem.Allocator) !Sol {
    var iter = std.mem.tokenizeScalar(u8, str, '\n'); // or std.mem.splitScalar(u8, str, '\n');
    var entries = std.array_hash_map.Auto(i32, i32).empty;
    defer entries.deinit(allocator);

    while (iter.next()) |line| {
        const num = try std.fmt.parseInt(i32, line, 10);
        const val = entries.get(num);
        try entries.put(allocator, num, (val orelse 0) + 1);
    }

    var pairs = entries.iterator();
    const top: [3][2]i32 = @splat(@splat(0));
    var hi: i32 = 0;
    var lo: i32 = 0;
    while (pairs.next()) |pair| {
        const k = pair.key_ptr.*;
        const v = pair.value_ptr.*;
        print("{}: {}\n", .{ k, v });
        if (v > lo) {
            top[0];
            top[1];
            top[2];
        }
    }

    for (top, 0..) |kv, i| {
        print("top {}: {} {}\n", .{ i + 1, kv[0], kv[1] });
    }

    return .{};
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    var arena = init.arena;
    // var gpa = init.gpa;
    const allocator = arena.allocator();

    try std.Io.File.stdout().writeStreamingAll(init.io, "Example:\n");
    print("{s}\n", .{example});
    // try std.Io.File.stdout().writeStreamingAll(init.io, "Input:\n");
    // print("{s}\n", .{input});

    const start = std.Io.Clock.now(.real, io);
    const sol = try day1(example, allocator);
    // const sol = try day1(input, allocator);
    const end = std.Io.Clock.now(.real, io);
    const elapsed = end.nanoseconds - start.nanoseconds;

    print("Solutions: {} {}\n", sol);
    print("Elapsed: {}ns\n", .{elapsed});
}

const test_alloc = std.testing.allocator;

test "examples" {
    const sol = try day1(example, test_alloc);
    try expect(sol.p1 != 0);
    try expect(sol.p2 != 0);
}

test "answers" {
    const sol = try day1(input, test_alloc);
    try expect(sol.p1 != 0);
    try expect(sol.p2 != 0);
}
