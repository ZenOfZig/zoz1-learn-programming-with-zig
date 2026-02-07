// https://zenofzig.com/book/c4-while.html

const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const a_boxes = [_]?u8{
        100,
        10,
        null,
        30,
        120,
        null,
    };

    var n_i: usize = 0;

    while (n_i < a_boxes.len) : (n_i += 1) {
        if (a_boxes[n_i]) |n_pts|
            print(
                "{}. You got {} energy points!\n",
                .{ n_i + 1, n_pts },
            )
        else
            print(
                "{}. Empty crate! \n",
                .{n_i + 1},
            );
    }
}
