// https://zenofzig.com/book/c5-pointers.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {

    // define a variable
    var n_a: u8 = 42;

    // the pointer n_x is constant but points
    // to an address that holds a variable
    const n_x: *u8 = &n_a;

    // print the content at the address
    print("n_x: {}\n", .{n_x.*});

    // increment
    n_x.* += 1;

    // once again, print the content at the address
    print("n_x: {}\n", .{n_x.*});
}
