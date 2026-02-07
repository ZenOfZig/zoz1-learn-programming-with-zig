// https://zenofzig.com/book/c6-enums.html

const std = @import("std");

const print = std.debug.print;

const EngineStatus = enum(i8) {
    failure = -1,
    off = 0,
    on = 1,
    testing, // 2
    autorepairing, // 3
};

pub fn main() void {

    // std.meta.fields - field information
    print("\nNumber of states: {any}\n", .{std.meta.fields(EngineStatus).len});

    // std.meta.tags - all enum values as an array
    print("All detected possible states:\n", .{});

    for (std.meta.tags(EngineStatus)) |e_status| {
        print(" {} - \"{s}\" = {d}\n",

            // state
            .{
                e_status,

                @tagName(e_status),
                @intFromEnum(e_status),
            });
    }
}
