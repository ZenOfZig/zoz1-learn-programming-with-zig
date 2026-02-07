// https://zenofzig.com/book/c6-enums.html

const std = @import("std");

const print = std.debug.print;

const EngineStatus = enum(u2) {

    // this variable gives a value to the type
    // not to individual instances
    var n_starts: u32 = 0;

    on,
    off,
    failure,
};

pub fn main() void {
    const e_status1 = EngineStatus.on;

    // global access, modifies the type’s data
    EngineStatus.n_starts += 1;

    var e_status2 = EngineStatus.on;

    // global access
    EngineStatus.n_starts += 1;

    print("Motor state 1: {}\n", .{e_status1});

    e_status2 = EngineStatus.off;

    print("Motor state 2: {}\n", .{e_status2});

    print("Motor start counter: {}\n", .{EngineStatus.n_starts});
}
