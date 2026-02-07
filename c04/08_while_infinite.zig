// https://zenofzig.com/book/c4-while.html

const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    print("before the while\n", .{});

    while (true) {
        // nothing here for now
    }

    print("We never get here\n", .{});
}
