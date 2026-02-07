// https://zenofzig.com/book/c5-keyboard-input.html

const std = @import("std");

const print = std.debug.print;

// standard input is defined in Zig as a "file descriptor"
const stdin = std.fs.File.stdin();

// a "large enough" array to hold keyboard input
var a_input_buffer: [1024]u8 = undefined;

// the prompt marks the start of each terminal line
const s_prompt = "?> ";

pub fn main() !void {

    // print the prompt
    print("{s}", .{s_prompt});

    // when reading from stdin we use the try keyword because
    // it might fail and return an Error, or the number of bytes read
    const n_len = try stdin.read(&a_input_buffer);

    // create a slice from the input buffer
    const z_x = a_input_buffer[0 .. n_len - 1];

    // print what the user wrote
    print("{s}{s}\n", .{ s_prompt, z_x });
}
