// https://zenofzig.com/book/c3-slices.html

const std = @import("std");

const print = std.debug.print;

fn show_weapons(z_pows: []const u8) void {
    const n_what: u8 = z_pows[0];

    const s_weapon = switch (n_what) {
        0 => "Rock",
        1 => "Paper",
        2 => "Scissors",
        3 => "Weight Gain 3000",
        4 => "I call it \"laser\"",
        else => "not allowed!",
    };

    print("\t{s}\n", .{s_weapon});

    if (z_pows.len > 1) {
        show_weapons(z_pows[1..]);
    }
}

pub fn main() void {

    // available weapons
    const a_weapon_codes = [_]u8{
        0,
        1,
        2,
        3,
        4,
        // ...
    };

    // the player has this weapon skill level
    const n_weapons_lvl = 5;

    // which weapons can be used with the achieved level
    const z_can_use = if (n_weapons_lvl > 4)
        a_weapon_codes[0..]
    else
        a_weapon_codes[0..3];

    print("\nAt level {} you can use these weapons:\n", .{n_weapons_lvl});

    show_weapons(z_can_use);
}
