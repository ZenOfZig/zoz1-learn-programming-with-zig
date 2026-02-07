// https://zenofzig.com/book/c1-tuples-and-text.html

const std = @import("std");

pub fn main() void {
    const s_name = "Programmer";

    std.debug.print(
        \\Hello, {s},
        \\I was waiting for you.
        \\
    , .{s_name});
}
