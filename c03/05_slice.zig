// https://zenofzig.com/book/c3-slices.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const a_nums = [_]u8{ 11, 21, 3, 14, 35, 8 };

    const z_range = a_nums[2..5];

    print("Slice z_range: \n\t {any}\n", .{z_range});

    print("\tFirst element of the slice: {}\n", .{z_range[0]});

    print("\tSecond element of the slice: {}\n", .{z_range[1]});

    print("\tThird element of the slice: {}\n", .{z_range[2]});
}
