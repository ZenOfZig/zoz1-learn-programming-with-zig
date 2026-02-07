// https://zenofzig.com/book/c2-switch.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const n_code = 404;

    const s_response = switch (n_code) {
        200 => "Page found",

        301 => "Redirect",

        404 => "Page not found",

        500 => "Server error",

        else => "Unknown error",
    };

    print("The address responded with: {d} '{s}'.\n", .{ n_code, s_response });
}
