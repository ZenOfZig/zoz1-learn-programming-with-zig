// https://zenofzig.com/book/c4-loops.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const a_scores = [_]u16{ 9000, 8000, 5000, 4200, 3800 };

    // well this was painful to type out, LOL
    print("\n", .{});

    print("  ╔════════════════════════════╗\n", .{});

    print("  ║         HIGH SCORES        ║\n", .{});

    print("  ║____________________________║\n", .{});

    print("  ║ {}º |       {}   pts      ║\n", .{ 1, a_scores[0] });

    print("  ║ {}º |       {}   pts      ║\n", .{ 2, a_scores[1] });

    print("  ║ {}º |       {}   pts      ║\n", .{ 3, a_scores[2] });

    print("  ║ {}º |       {}   pts      ║\n", .{ 4, a_scores[3] });

    print("  ║ {}º |       {}   pts      ║\n", .{ 5, a_scores[4] });

    print("  ╚════════════════════════════╝\n", .{});
}
