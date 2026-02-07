// https://zenofzig.com/book/c2-switch.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const n_age: u8 = 16;

    switch (n_age) {
        0...3 => {
            print("You are a baby\n", .{});
        },

        4...10 => {
            print("You’re a toddler\n", .{});
        },

        11...15 => {
            print("You’re very young\n", .{});
        },

        16...17 => {
            print("Young, but old enough to drive\n", .{});
        },

        18...255 => {
            print("Yo’re an adult", .{});
        },
    }
}
