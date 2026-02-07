// https://zenofzig.com/book/c5-generating-random-keys.html

const std = @import("std");

const print = std.debug.print;

pub fn get_key(o_alloc: std.mem.Allocator, n_size: usize) ![]const u8 {
    const s_key = try o_alloc.alloc(u8, n_size);

    // generate bytes until the s_key buffer is full
    std.crypto.random.bytes(s_key);

    return s_key;
}

pub fn main() !void {
    const gpa = std.heap.page_allocator;

    const s_key = try get_key(gpa, 16);

    for (s_key) |c_x| print("{X} ", .{c_x});

    print("\n", .{});
}
