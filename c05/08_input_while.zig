// https://zenofzig.com/book/c5-keyboard-input.html

const std = @import("std");

const print = std.debug.print;

// const stdin = std.fs.File.stdin();

const stdin = std.Io.File.stdin();

// read a line of up to 1024 characters and return the content
fn readln(io: std.Io, o_alloc: std.mem.Allocator) ![]const u8 {
    var a_input_buffer: [1024]u8 = undefined;

    var o_reader = stdin.reader(io, &a_input_buffer);
    // when reading from stdin we use the try keyword
    // because it might return an Error or the number of bytes read
    // const n_len = try o_reader.interface.readSliceShort(&a_input_buffer);

    const s_line = try o_reader.interface.takeDelimiterExclusive('\n');
    // we request space on the heap for the read data
    // const s_resp = try o_alloc.alloc(u8, n_len - 1);

    // copy the content read into the allocated space (s_resp)
    return try o_alloc.dupe(u8, s_line);
    // the function returns the string that was read
}

// prompt at the start of each terminal line
const s_prompt = "?> ";

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    // declare a memory allocator to store data
    const gpa = std.heap.page_allocator;

    while (true) {

        // print the prompt
        print("{s}", .{s_prompt});

        // read keyboard input using try ->
        // to catch any possible error
        const s_command = try readln(io, gpa);

        // compare strings using the standard library function
        if (std.mem.eql(u8, s_command, "EXIT")) {
            print("Program interrupted. See you later.\n", .{});
            break;
        }

        // print what the user typed
        print("{s}{s}\n", .{ s_prompt, s_command });

        // free the allocated memory
        gpa.free(s_command);
    }
}
