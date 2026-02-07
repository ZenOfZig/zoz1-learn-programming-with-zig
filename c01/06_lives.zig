// https://zenofzig.com/book/c1-variables-and-constants.html

const std = @import("std");

// lives at the start of the game

const N_START_LIVES: u8 = 3;

pub fn main() void {

    // current lives at the start of the game
    var n_lives = N_START_LIVES;

    std.debug.print("You have {d} lives\n", .{n_lives});

    std.debug.print("Oh no! You just died.\n", .{});

    // the player lost one life
    n_lives -= 1;

    std.debug.print("Now you have {d} lives\n", .{n_lives});

    std.debug.print("You found an extra life.\n", .{});

    // the player picked up an extra life
    n_lives += 1;

    std.debug.print("Now you have {d} lives\n", .{n_lives});
}
