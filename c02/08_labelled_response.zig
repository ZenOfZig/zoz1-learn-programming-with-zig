// https://zenofzig.com/book/c2-labeled-blocks.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const n_x = important_label: {
        break :important_label 42; // return 42 which gets assigned to n_x

    };

    print("Answer to the ultimate question of life, the universe, and everything: {d}\n", .{n_x});
}
