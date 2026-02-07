// https://zenofzig.com/book/c3-slices.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    var a_nums = [_]u8{ 11, 21, 3, 14, 35, 8 };

    // create a slice pointing to indexes: 2,3,4
    const z_range = a_nums[2..5];

    print("Slice z_range: \n\t {any}\n", .{z_range});

    print("\tElement 1 of the slice: {}\n", .{z_range[0]});

    // change the first element of the slice
    z_range[0] = 55;

    print("\tElement 1 of the slice after change: {}\n", .{z_range[0]});

    // change element at index 3 of the array (second in the slice)
    a_nums[3] = 13;

    print("\tElement 2 of the slice: {}\n", .{z_range[1]});

    // change element at index 4 of the array (third in the slice)
    a_nums[4] = 42;

    print("\tElement 3 of the slice: {}\n", .{z_range[2]});

    print("\nSlice z_range after the changes: \n\t {any}\n", .{z_range});

    print("\nArray a_nums after the changes: \n\t {any}\n", .{a_nums});
}
