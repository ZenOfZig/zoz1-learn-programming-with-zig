// https://zenofzig.com/book/c3-accessing-elements.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const a_numbers = [_]u8{ 8, 5, 10, 6, 12 };

    const n_first_position = 0;

    // !? Can you spot the mistake?
    const n_last_position = a_numbers.len;

    print(
        "The first element of a_numbers is at index [{}]: {}\n",
        .{
            n_first_position,
            a_numbers[n_first_position],
        },
    );

    print(
        "The last element is at index [{}]: {}\n",
        .{
            n_last_position,
            a_numbers[n_last_position],
        },
    );
}
