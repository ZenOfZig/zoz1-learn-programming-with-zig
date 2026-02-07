// https://zenofzig.com/book/c5-generating-strings.html

const std = @import("std");

const print = std.debug.print;

// get the pin for a given index
fn get_pin4index(n_x: usize) usize {
    const n_a = n_x + 1;

    // pentagonal number formula limited to 6 digits
    return (n_a * (3 * n_a - 1)) / 2 % 1_000_000;
}

pub fn main() void {

    // variable defined at compile time
    comptime var a_pins: [1000]usize = undefined;

    // block executed by the compiler
    comptime {
        @setEvalBranchQuota(2000);

        for (0..a_pins.len) |n_i| {
            a_pins[n_i] = get_pin4index(n_i);
        }
    }

    // runtime loop to print
    // the pins generated at compile time
    for (a_pins[0..10].*, 0..) |n_pin, n_i| {
        print("a_pins[{}]: {}\n", .{ n_i, n_pin });
    }
}
