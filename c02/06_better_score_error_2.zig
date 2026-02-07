// https://zenofzig.com/book/c2-nested-conditions.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const n_record = 1200;

    const n_score = 5000;

    const n_maximum_score = 4000;

    if (n_record < n_score) {
        print("Your score {} is higher than the record ( {} )\n", .{ n_score, n_record });

        if (n_score > n_maximum_score) {
            print("Your score {} is impossible.\nYou cheated!\n", .{n_score});
        }
    }
}
