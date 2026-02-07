// https://zenofzig.com/book/c2-if-else-that-return-values.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const n_age = 18;

    const s_response = if (n_age < 18) "underage" else "an adult";

    print("You are {s}\n", .{s_response});
}
