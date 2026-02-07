// https://zenofzig.com/book/c2-if-else.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const n_time_record = 10.0;

    const n_time = 11.0;

    if (n_time < n_time_record) {
        print(
            "Congratulations! With your time: {}, you’ve beaten the previous record ({}).\n",
            .{
                n_time,
                n_time_record,
            },
        );
    } else {
        print(
            "Keep trying. Your time: {} is worse than the previous record ({}).\n",
            .{
                n_time,
                n_time_record,
            },
        );
    }
}

