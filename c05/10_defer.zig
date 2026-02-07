// https://zenofzig.com/book/c5-keyboard-input.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {

    // postpone
    defer print("Launch!\n", .{});

    // postpone the execution
    defer for (1..4) |n_i|
        print("{},\n", .{4 - n_i});

    print("Countdown:\n", .{});
}
