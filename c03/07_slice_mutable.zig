// https://zenofzig.com/book/c3-slices.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    var a_nums = [_]u8{ 11, 21, 3, 14, 35, 8 };

    // we create a slice pointing to indices: 2,3,4
    var z_range = a_nums[2..5];

    print("Slice z_range: \n\t {any}\n", .{z_range});

    print("\tElement 1 of the slice: {}\n", .{z_range[0]});

    // now the slice points to indices: 0,1,2
    z_range = a_nums[0..3];

    print("Slice z_range: \n\t {any}\n", .{z_range});

    print("\tElement 1 of the slice: {}\n", .{z_range[0]});
}
