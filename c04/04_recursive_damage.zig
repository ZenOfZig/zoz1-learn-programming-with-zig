// https://zenofzig.com/book/c4-recursive-functions.html

const std = @import("std");
const print = std.debug.print;

fn dmg_accumulation(z_x: []const u8, n_acc: u16) u16 {
    print("\nCurrent sum: {}, Incoming attacks: {any}", .{ n_acc, z_x });
    return if (z_x.len > 0)
        dmg_accumulation(z_x[1..], n_acc + z_x[0])
    else
        n_acc;
}

pub fn main() void {

    // series of attacks on the player
    const a_attacks = [_]u8{
        1, 3, 11,
        4, 5,
    };

    const n_total_damage = dmg_accumulation(
        a_attacks[0..],
        0,
    );
    print(
        "\nTotal damage: {}\n",
        .{
            n_total_damage,
        },
    );
}
