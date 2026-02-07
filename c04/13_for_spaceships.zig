// https://zenofzig.com/book/c4-for.html

const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const a_spaceship = [_][]const u8{
        "Fighter",
        "VViper",
        "Silver Hawk",
        "Saint Dragon",
        "Arrowhead",
    };

    const a_attack = [_]u16{
        200, // single shot - can be double
        450, // with powerups
        400, // shot + missiles + laser
        375, // frontal shot with powerups
        600, // powerful laser + Force capsule
    };

    const a_speed = [_]u16{
        150, // slow
        300, // fast with powerups
        275, // medium speed
        200, // slow mecha due to articulated tail
        180, // slow
    };

    print("Most popular combat models: \n", .{});
    print("-------------------------------------------------\n", .{});
    print("#\t| MODEL\t\t| ATTACK\t| SPEED\t \n", .{});
    print("-------------------------------------------------\n", .{});

    for (a_spaceship, a_attack, a_speed, 0..) // loop to list combined arrays
    | // data capture
        s_model, // ship model
        n_pow, // attack points
        n_speed, // ship speed
        n_i, // index

    | {
        print("{}\t| {s}\t| {}\t\t| {}\t \n", // print the data
            .{ n_i + 1, s_model, n_pow, n_speed });
    }
}
