// https://zenofzig.com/book/c5-keyboard-input.html

const std = @import("std");

const print = std.debug.print;

// a "large enough" array to hold keyboard input - now used as the reader's buffer
var a_input_buffer: [1024]u8 = undefined;

// the prompt marks the start of each terminal line
const s_prompt = "?> ";

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    const stdin = std.Io.File.stdin();

    // print the prompt
    print("{s}", .{s_prompt});

    // pass the buffer to the reader so it has room to check for '\n'
    var o_reader = stdin.reader(io, &a_input_buffer);

    // read one line, without the trailing newline
    const s_line = try o_reader.interface.takeDelimiterExclusive('\n');

    // print what the user wrote
    print("{s}{s}\n", .{ s_prompt, s_line });
}
