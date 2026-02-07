// https://zenofzig.com/book/c4-for.html

const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const a_powerups = [_]?[]const u8{
        "Turbo Boost", // increases speed
        "Double laser", // attack
        null, // DEACTIVATED !!!
        null, // CORRUPT DATA !!!
        "Shield Field", // defense only
        "Emergency Kit", // restores energy
        null, // Name unknown but still valid
        "OverdriveCore", // mega power-up
        "Deleted",
        "Deleted",
        // ...and so on for the rest
    };

    const a_pow_attack = [_]?u16{
        null, // Turbo Boost gives no attack
        80, // Double Laser
        null,
        777,
        null, // Shield Field gives no attack
        null, // Emergency Kit is not offensive
        null,
        180, // Overdrive Core
        null,
        null,
        // ...
    };

    const a_pow_def = [_]?u16{
        5, // Turbo Boost gives some defense
        null, // Double Laser gives no defense
        null,
        777,
        40, // Shield Field
        null, // Emergency Kit
        null, // ?
        20, // Overdrive Core
        null,
        null,
        // ...
    };

    const a_pow_heal = [_]?u16{
        null, // no healing
        null, // no healing
        null,
        777,
        null, // Shield Field doesn’t heal
        100, // Emergency Kit heals!
        200, // ? This was likely a healing item
        null, // Overdrive Core
        null,
        null,
        // ...
    };

    print("Power ups for the ship: \n", .{});
    print("======================================================\n", .{});
    print("#\t| NAME\t\t| ATK.\t| DEF.\t| HP.\t \n", .{});
    print("======================================================\n", .{});

    var n_i: usize = 0;

    loop: switch (n_i) {
        else => {
            for (
                a_powerups[n_i..],
                a_pow_attack[n_i..],
                a_pow_def[n_i..],
                a_pow_heal[n_i..],
                n_i..,
            )
            // loop to list the combined arrays
            | // data capture
                s_name, // ship model
                n_att, // attack points
                n_def, // defense points
                n_energy, // energy points
                n_ix, // index
            | {

                // index 2 is deactivated -> skip it
                if (n_ix == 2) continue;

                // database wiped
                // exit after record 8
                if (n_ix > 7) break;

                // if data is corrupt, all fields = 777
                if (n_att == 777) {
                    n_i = n_ix + 1;

                    continue :loop n_i;
                }

                // handle some null names
                const s_name_pow: []const u8 = s_name orelse "UNKNOWN";

                print("{}\t| {s}\t\t| {} \t| {}\t| {}\t  \n", //
                    .{
                        n_ix + 1, // index
                        s_name_pow, // name
                        n_att orelse 0, // attack points
                        n_def orelse 0, // defense points
                        n_energy orelse 0, // energy
                    });
            }
        },
    }
}
