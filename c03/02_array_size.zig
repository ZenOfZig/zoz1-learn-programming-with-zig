// https://zenofzig.com/book/c3-arrays.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const a_numbers_1 = [_]u8{ 2, 18, 78, 1, 3 };

    const a_numbers_2 = [_]u16{ 8, 5, 10, 6, 12 };

    const n_len_1 = a_numbers_1.len;

    const n_len_2 = a_numbers_2.len;

    // check array lengths
    print("a_numbers_1.len = {} elements \n", .{n_len_1});

    print("a_numbers_2.len = {} elements \n\n", .{n_len_2});

    // check array types
    print("a_numbers_1 type = {} \n", .{@TypeOf(a_numbers_1)});

    print("a_numbers_2 type = {} \n\n", .{@TypeOf(a_numbers_2)});

    // check size of one element
    print("a_numbers_1 element size = {d} bytes\n", .{@sizeOf(@TypeOf(a_numbers_1[0]))});

    print("a_numbers_2 element size = {d} bytes\n\n", .{@sizeOf(@TypeOf(a_numbers_2[0]))});

    // type of the length value
    print("a_numbers_1.len type = {} \n", .{@TypeOf(n_len_1)});

    print("a_numbers_2.len type = {} \n\n", .{@TypeOf(n_len_2)});

    // size of the length value
    print("a_numbers_1.len = {} bytes \n", .{@sizeOf(@TypeOf(n_len_1))});

    print("a_numbers_2.len = {} bytes.\n", .{@sizeOf(@TypeOf(n_len_2))});
}
