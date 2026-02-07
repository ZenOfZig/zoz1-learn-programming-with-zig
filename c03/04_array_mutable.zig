// https://zenofzig.com/book/c3-mutable-arrays.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    var a_nums = [_]u16{ 8, 5, 10, 6, 12 };

    print("a_nums is:\n\t {any}\n", .{a_nums});

    // we increment the first element by 1
    a_nums[0] = a_nums[0] + 1;

    // we change the fourth element (index 3)
    a_nums[3] = 0;

    print("After the change, a_nums is: \n\t {any}\n", .{a_nums});
}
