// https://zenofzig.com/book/c3-slices.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const a_powerups = [_]u8{ 1, 2, 3, 4, 5, 7, 8 };

    // the player has these experience points
    const n_exp = 3000;

    // depending on the experience points
    // the available powerups are different
    const z_available_powerups = if (n_exp > 2000)
        a_powerups[0..]
    else
        a_powerups[0..3];

    print(
        "With your experience points: {}\nYou can choose these powerups: \n\t {any}\n",
        .{
            n_exp,
            z_available_powerups,
        },
    );
}
