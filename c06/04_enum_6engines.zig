// https://zenofzig.com/book/c6-enums.html

const std = @import("std");

const print = std.debug.print;

const EngineStatus = enum(u3) {
    var n_can_start: u32 = 0; // EngineStatus type data

    failure,
    off,
    on,
    autorepairing,

    // method for a specific instance (receives self)
    fn can_start(self: EngineStatus) bool {
        return switch (self) {
            .autorepairing, .failure => false,

            else => true,
        };
    }

    // method of the type (does not receive self)
    fn count_can_start() void {
        EngineStatus.n_can_start += 1;
    }
};

pub fn main() void {
    const a_engines = [_]EngineStatus{
        .off,
        .off,
        .on,
        .autorepairing,
        .off,
        .failure,
    };

    for (a_engines) |e_status| {
        if (e_status.can_start()) EngineStatus.count_can_start();

        print("{}\n", .{e_status});
    }

    print("There are {} engines available.\n", .{EngineStatus.n_can_start});
}
