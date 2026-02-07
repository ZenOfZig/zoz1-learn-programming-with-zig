// https://zenofzig.com/book/c4-recursive-functions.html

const std = @import("std");
const print = std.debug.print;

fn dmg_accumulation_ntc(z_x: []const u8) u16 {
    if (z_x.len == 0) {
        print("\nFinal case: we return 0\n", .{});
        return 0;
    }

    print("\nRecursive case: we return {} + recursion({any}) \n", .{ z_x[0], z_x[1..] });
    return z_x[0] + dmg_accumulation_ntc(z_x[1..]);
}

pub fn main() void {

    // series of attacks on the player
    const a_attacks = [_]u8{
        1, 3, 11,
        4, 5,
    };

    const n_total_damage = dmg_accumulation_ntc(a_attacks[0..]);
    print("\nTotal damage: {}\n", .{n_total_damage});
}
