// https://zenofzig.com/book/c2-switch.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {
    const n_code = 404;

    const t_resp = switch (n_code) {
        200...399 => |n_c| .{ n_c, "Page exists or is being redirected" },

        400...499 => |n_c| .{ n_c, "Page not found or invalid request" },

        500...599 => |n_c| .{ n_c, "Server error" },

        else => |n_c| .{ n_c, "Unknown error" },
    };

    print("The address responded with: {d} - '{s}'.\n", t_resp);
}
