// https://zenofzig.com/book/c1-character-representation.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const c_a = 'a';

    print("\nCharacter '{c}':", .{c_a});

    print("\n_______________________________", .{});

    print("\ndecimal:\t\t{d}", .{c_a});

    print("\nhexadecimal:\t{x}", .{c_a});

    print("\nbinary:\t\t{b}\n", .{c_a});
}
