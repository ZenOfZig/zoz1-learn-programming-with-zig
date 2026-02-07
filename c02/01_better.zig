// https://zenofzig.com/book/c2-decisions.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const n_record = 1200;

    const n_score = 3000;

    if (n_score > n_record) {
        print("Congratulations! You've beaten the high score.\n", .{});
    }
}
