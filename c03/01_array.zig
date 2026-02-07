// https://zenofzig.com/book/c3-arrays.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {

    // size inferred from data and type
    const a_numbers = [_]u8{ 1, 2, 3, 4, 5 };

    // size declared explicitly
    const a_numbers2: [5]u8 = .{ 1, 2, 3, 4, 5 };

    print("Length of a_numbers is: {}.\n", .{a_numbers.len});

    print("a_numbers2 printed is: {any}.\n", .{a_numbers2});
}
