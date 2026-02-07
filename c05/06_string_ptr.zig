// https://zenofzig.com/book/c5-string-types.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const s_a: [*:0]const u8 = "Hi everyone!";

    var n_i: usize = 0;

    var c_x: u8 = s_a[n_i];

    // compare if the char is null
    while (c_x != 0) : ({
        n_i += 1;

        c_x = s_a[n_i];
    }) {
        print("{c}", .{c_x});
    }

    // accessing .len causes a compile error
    // print("\nLength: {}\n", .{s_a.len});
    print("\nLongitud: {}\n", .{n_i});
}
