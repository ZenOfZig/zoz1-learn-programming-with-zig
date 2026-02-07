// https://zenofzig.com/book/c2-switch.html

const std = @import("std");

const print = std.debug.print;

// simulate a request to a web page and get the response code
fn get_dummy_page_response() u16 {
    return 404;
}

// simulate logging that a page does not exist
fn dummy_db_pre_hook() void {
    print("Log in the database that the page DOES NOT EXIST\n", .{});
}

pub fn main() void {

    // simulate getting the response code from a url
    const t_resp = sw: switch (get_dummy_page_response()) {

        // response 0 is impossible
        // but we use it here for an internal operation
        0 => {
            dummy_db_pre_hook();

            break :sw .{ 404, "Page not found" };
        },

        100, 101, 102 => |n_c| .{ n_c, "That code does not exist" },

        200...399 => |n_c| blk: {
            break :blk if (n_c == 200)
                .{ n_c, "Page exists" }
            else
                .{ n_c, "Exists but redirected" };
        },

        400...499 => |n_c| blk: {
            break :blk switch (n_c) {
                400 => .{ n_c, "Bad request" },

                401 => .{ n_c, "Unauthorized" },

                403 => .{ n_c, "Forbidden" },

                404 => {

                    // return to the outer switch passing value 0
                    continue :sw 0;
                },

                else => .{ n_c, "Client error" },
            };
        },

        500...599 => |n_c| .{ n_c, "Internal server error" },

        else => |n_c| .{ n_c, "Unknown response code" },
    };

    print("The address responded with: {d} - '{s}'.\n", t_resp);
}
