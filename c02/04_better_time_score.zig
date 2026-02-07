// https://zenofzig.com/book/c2-if-else-if-else.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const n_time_record = 10.0;

    const n_time = 11.0;

    const n_record = 1200;

    const n_score = 3000;

    if (n_time < n_time_record) {
        print(
            "Congratulations! With your time: {} you’ve beaten the previous record ({}).\n",
            .{
                n_time,
                n_time_record,
            },
        );
    } else if (n_score > n_record) {
        print(
            "Even though your time wasn’t better, you scored more points ({}) than before ({})\n",
            .{
                n_score,
                n_record,
            },
        );
    } else {
        print(
            "Keep trying to improve neither your time nor your score beat the previous record.\n",
            .{},
        );
    }
}

