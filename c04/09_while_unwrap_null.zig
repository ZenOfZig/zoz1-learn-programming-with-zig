// https://zenofzig.com/book/c4-while.html

const std = @import("std");
const print = std.debug.print;

// this one will crash, the next one will fix it
pub fn main() void {
    const a_boxes = [_]u8{
        100,
        10,
        null, // empty crate
        30,
        120,
        null, // empty crate
    };

    var n_i: usize = 0;

    while (a_boxes[n_i]) |n_pts| : (n_i += 1) {
        print(
            "{}. You’ve gained {} energy points!\n",
            .{
                n_i + 1,
                n_pts,
            },
        );
    } else {
        print(
            "{}. Empty crate! \n",
            .{n_i + 1},
        );
    }
}
