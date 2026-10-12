// https://zenofzig.com/book/c3-slices.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const n_score = 10007;

    const N_WIDTH = 8;

    // get how many times 10 fits into the score
    const n_has_zeros = std.math.log10(n_score);

    // calculate how many 0s to pad on the left
    const n_pad_width = N_WIDTH - n_has_zeros - 1;

    // left-padding zeros as a string
    // we use @splat repeating the '0' char to fill the empty spaces
    const s_score_pad: [n_pad_width]u8 = @splat('0');

    const s_resp: []const u8 = std.fmt.comptimePrint("{s}{}", .{ s_score_pad, n_score });

    // finally we concatenate two slices (strings) using ++
    print("{s}: \n", .{"SCORE: " ++ s_resp});
}
