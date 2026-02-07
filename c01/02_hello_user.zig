// https://zenofzig.com/book/c1-variables-and-constants.html

const std = @import("std");

pub fn main() void {
    std.debug.print("\nHello, user.\n", .{});
}
