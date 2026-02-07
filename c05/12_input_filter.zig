// https://zenofzig.com/book/c5-keyboard-input.html

const std = @import("std");

const print = std.debug.print;

const s_prompt = "?> ";

fn valid_char(c_x: u8) bool {
    return switch (c_x) {
        '0'...'9' => true,

        'A'...'Z' => true,

        '.', ',', '!', ':', '?' => true,

        else => false,
    };
}

fn filter(o_alloc: std.mem.Allocator, s_txt: []const u8) ![]const u8 {
    var s_resp = try o_alloc.alloc(u8, s_txt.len);

    for (s_txt, 0..) |c_x, n_i|
        s_resp[n_i] = if (valid_char(c_x)) c_x else ' ';

    return s_resp;
}

pub fn main() !void {

    // declare a memory allocator to store data
    const gpa = std.heap.page_allocator;

    {
        const s_command_up = "THE * SYSTEM <@ IS FROZEN * COULD YOU HELP? \\";

        print("{s}{s}\n", .{ s_prompt, s_command_up });

        const s_command_filtered = try filter(gpa, s_command_up);

        defer gpa.free(s_command_filtered);

        print("{s}{s}\n", .{ s_prompt, s_command_filtered });
    }
}
