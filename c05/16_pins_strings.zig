// https://zenofzig.com/book/c5-generating-strings.html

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

// declare the maximum PIN length
const N_PIN_LENGTH = 6;

// start the series at slightly higher numbers
const N_START = 100;

pub fn main() void {
    comptime var a_pins: [1000][N_PIN_LENGTH]u8 = undefined;

    comptime {

        // at compile time:
        // we have at least 1000 * (6 + 6) = 12000 visible iterations
        // 1000 from the for loop and (6 + 6) from left_pad_zeros
        // plus ~2000 from the previous example = 14000
        @setEvalBranchQuota(14000);

        for (0..a_pins.len) |n_i| {

            // get the PIN based on the index
            const n_pin = get_pin4index(n_i + N_START);

            // convert the PIN to a zero-padded string
            a_pins[n_i] = left_pad_zeros(n_pin, N_PIN_LENGTH);
        }
    }

    // print the first 5
    // and last 5 PINs to check the result
    for (a_pins[0..5].*, 0..) |s_pin, n_i| {
        print("a_pins[{}]: {s}\n", .{ n_i, s_pin });
    }

    print("...\n", .{});

    const n_last = a_pins.len;

    for (a_pins[n_last - 5 .. n_last].*, n_last - 5..) |s_pin, n_i| {
        print("a_pins[{}]: {s}\n", .{ n_i, s_pin });
    }
}
