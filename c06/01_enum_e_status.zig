// https://zenofzig.com/book/c6-enums.html

const std = @import("std");

const print = std.debug.print;

const EngineStatus = enum {
    on,

    off,
};

pub fn main() void {
    const e_status_1 = EngineStatus.off;

    print("Motor state 1: {}\n", .{e_status_1});
}
