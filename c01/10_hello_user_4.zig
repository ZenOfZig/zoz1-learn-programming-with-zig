// https://zenofzig.com/book/c1-tuples-and-text.html

const std = @import("std");

pub fn main() void {
    const s_name = "Programmer";

    const n_age = 20;

    std.debug.print("\nHello, {s}.\nYou are {d} years old.\n", .{
        s_name,
        n_age,
    });
}

