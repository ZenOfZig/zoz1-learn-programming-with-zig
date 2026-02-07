// https://zenofzig.com/book/c4-loops.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const a_scores = [_]u16{ 9000, 8000, 5000, 4200, 3800 };

    // this one was even more painful to type out, XD
    print("\n", .{});

    print("  ╔════════════════════════════╗\n", .{});

    print("  ║         HIGH SCORES        ║\n", .{});

    print("  ║____________________________║\n", .{});

    var n_i: u8 = 0;

    print("  ║ {}º |       {}   pts      ║\n", .{ n_i + 1, a_scores[n_i] });

    n_i = n_i + 1;

    print("  ║ {}º |       {}   pts      ║\n", .{ n_i + 1, a_scores[n_i] });

    n_i += 1;

    print("  ║ {}º |       {}   pts      ║\n", .{ n_i + 1, a_scores[n_i] });

    n_i += 1;

    print("  ║ {}º |       {}   pts      ║\n", .{ n_i + 1, a_scores[n_i] });

    n_i += 1;

    print("  ║ {}º |       {}   pts      ║\n", .{ n_i + 1, a_scores[n_i] });

    print("  ╚════════════════════════════╝\n", .{});
}
