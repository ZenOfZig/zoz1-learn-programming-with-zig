// https://zenofzig.com/book/c2-labeled-blocks.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const n_x = {};

    print("Empty: {} \n", .{n_x});
}
