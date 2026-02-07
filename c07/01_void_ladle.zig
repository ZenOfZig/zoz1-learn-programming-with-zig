// https://zenofzig.com/book/c7-functions-and-lists.html

const std = @import("std");
const print = std.debug.print;

fn empty() void {}

fn nothing() void {
    return;
}

pub fn main() void {
    const void_x = empty();

    const void_y = nothing();

    print("Returned empty:{} , nothing:{}\n", .{ void_x, void_y });
}
