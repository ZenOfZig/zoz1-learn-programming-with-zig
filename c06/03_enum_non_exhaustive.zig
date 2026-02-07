const std = @import("std");
const print = std.debug.print;

const EngineStatus = enum(u8) { // -> tag type is mandatory
    off,
    on,
    failure,
    _, // <- marks it as non-exhaustive
};

pub fn main() void {
    // normal value with a declared tag
    const e_1: EngineStatus = .on;

    // legal, even 33 isn't a declared tag
    const e_2: EngineStatus = @enumFromInt(33);

    print(
        "status 1 = {}, int = {}\n",
        .{ e_1, @intFromEnum(e_1) },
    );
    print(
        "status 2 = {}, int = {}\n",
        .{ e_2, @intFromEnum(e_2) },
    );

    // cover values with else
    switch (e_2) {
        .off => print("engine off\n", .{}),
        .on => print("engine on\n", .{}),

        // .failure => print("engine failure\n", .{}),

        // if we omit .failure, _ => isn’t enough,
        // we need else
        else => |n_val| print("other value: {}\n", .{n_val}),

        // if you only include only _ you’ll get an error
        // because .failure is declared but not covered
        _ => |n_val| print("undeclared value: {}\n", .{n_val}),
    }
}
