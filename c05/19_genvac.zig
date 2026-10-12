// https://zenofzig.com/book/c5-generating-random-keys.html

const std = @import("std");

const print = std.debug.print;

// get a PIN for an index
fn get_pin4index(n_x: usize) usize {
    const n_a = n_x + 1;

    // pentagonal number formula
    return (n_a * (3 * n_a - 1)) / 2 % 1_000_000;
}

// convert the number to a zero-padded string
fn left_pad_zeros(n_a: usize, n_len: usize) [n_len]u8 {
    comptime var s_resp: [n_len]u8 = undefined;

    for (0..n_len) |n_ix| {
        s_resp[n_ix] = '0';
    }

    var n_x: usize = n_a;

    if (n_x == 0) return s_resp;

    for (0..s_resp.len - 1) |n_i| {
        const n_pos = s_resp.len - 1 - n_i;

        const n_digit = n_x % 10;

        s_resp[n_pos] = @as(u8, '0' + n_digit);

        n_x = n_x / 10;
    }

    return s_resp;
}

fn get_permuted_index(n_i: usize, n_items: usize) usize {

    // simple deterministic seed
    return (n_i * 524287) % n_items;
}

pub fn get_key(io: std.Io, o_alloc: std.mem.Allocator, n_size: usize) ![]const u8 {
    const s_key = try o_alloc.alloc(u8, n_size);

    // generate bytes until the s_key buffer is full
    try std.Io.randomSecure(io, s_key);

    return s_key;
}

// declare the maximum PIN length
const N_PIN_LENGTH = 6;

const N_START = 100;

// declare the total number of PINs
const N_TOTAL_PINS = 1000;

// key length in bytes
const N_KEY_LENGTH = 16;

pub fn main(init: std.process.Init) !void {
    comptime var a_pins: [N_TOTAL_PINS][N_PIN_LENGTH]u8 = undefined;

    comptime {

        // add 1000 more for the call to get_permuted_index
        @setEvalBranchQuota(15000);

        for (0..a_pins.len) |n_i| {

            // get the PIN based on the index
            const n_pin = get_pin4index(n_i + N_START);

            // get a new position in the array
            const n_pos = get_permuted_index(n_i, N_TOTAL_PINS);

            // convert the PIN to a zero-padded string
            a_pins[n_pos] = left_pad_zeros(n_pin, N_PIN_LENGTH);
        }
    }

    const io = init.io;

    const gpa = std.heap.page_allocator;

    // print the first 5 and
    // last 5 PINs and keys to check the result
    for (a_pins[0..5].*, 0..) |s_pin, n_i| {
        const s_key = try get_key(io, gpa, N_KEY_LENGTH);

        defer gpa.free(s_key);

        print("{}:{s}:{X}", .{ n_i + 1, s_pin, s_key });

        print("\n", .{});
    }

    print("...\n", .{});

    const n_last = a_pins.len;

    for (a_pins[n_last - 5 .. n_last].*, n_last - 5..) |s_pin, n_i| {
        const s_key = try get_key(io, gpa, N_KEY_LENGTH);

        defer gpa.free(s_key);

        print("{}:{s}:{X}", .{ n_i + 1, s_pin, s_key });

        print("\n", .{});
    }
}
