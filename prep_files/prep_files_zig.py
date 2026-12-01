from datetime import UTC, datetime  # noqa: D100
from pathlib import Path

fmt_day = """const std = @import("std");
const mem = std.mem;
const expect = std.testing.expect;
const print = std.debug.print;
const ArrayList = std.ArrayList;

const Sol = struct { p1: i32 = 0, p2: i32 = 0 }; // change to []u8 if needed
const input: []const u8 = @embedFile("day{day}.txt");
const example =
    \\\\
;

fn day{day}(str: []const u8, allocator: mem.Allocator) !Sol {
    _ = allocator;
    _ = str;

    return .{};
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    var arena = init.arena;
    // var gpa = init.gpa;
    const allocator = arena.allocator();

    try std.Io.File.stdout().writeStreamingAll(init.io, "Example:\\n");
    print("{s}\\n", .{example});
    // try std.Io.File.stdout().writeStreamingAll(init.io, "Input:\\n");
    // print("{s}\\n", .{input});

    const start = std.Io.Clock.now(.real, io);
    const sol = try day{day}(example, allocator);
    // const sol = try day{day}(input, allocator);
    const end = std.Io.Clock.now(.real, io);
    const elapsed = end.nanoseconds - start.nanoseconds;

    print("Solutions: {} {}\\n", sol);
    print("Elapsed: {}ns\\n", .{elapsed});
}

const test_alloc = std.testing.allocator;

test "examples" {
    const sol = try day{day}(example, test_alloc);
    try expect(sol.p1 != 0);
    try expect(sol.p2 != 0);
}

test "answers" {
    const sol = try day{day}(input, test_alloc);
    try expect(sol.p1 != 0);
    try expect(sol.p2 != 0);
}
"""

fmt_all = """"""

for year in range(2015, datetime.now(tz=UTC).date().year + 1):
  d = Path(__file__).parent.parent / "zig" / "src" / str(year)
  if not d.exists():
    d.mkdir(exist_ok=True)
  for day in range(1, (25 if year < 2025 else 12) + 1):  # noqa: PLR2004
    zig = d / f"day{day}.zig"
    data = d / f"day{day}.txt"
    zig.touch()
    data.touch()
    if zig.read_text().strip() == "":
      zig.write_text(fmt_day.replace("{day}", str(day)), encoding="utf8", newline="\n")
    if data.read_text().strip() == "":
      data.write_text("", encoding="utf8", newline="\n")
