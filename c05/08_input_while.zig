// https://zenofzig.com/book/c5-keyboard-input.html

const std = @import("std");

const print = std.debug.print;

const stdin = std.fs.File.stdin();

// read a line of up to 1024 characters and return the content
fn readln(o_alloc: std.mem.Allocator) ![]const u8 {
    var a_input_buffer: [1024]u8 = undefined;

    // when reading from stdin we use the try keyword
    // because it might return an Error or the number of bytes read
    const n_len = try stdin.read(&a_input_buffer);

    // we request space on the heap for the read data
    const s_resp = try o_alloc.alloc(u8, n_len - 1);

    // copy the content read into the allocated space (s_resp)
    std.mem.copyForwards(u8, s_resp, a_input_buffer[0 .. n_len - 1]);

    // the function returns the string that was read
    return s_resp;
}

// prompt at the start of each terminal line
const s_prompt = "?> ";

pub fn main() !void {

    // declare a memory allocator to store data
    const gpa = std.heap.page_allocator;

    while (true) {

        // print the prompt
        print("{s}", .{s_prompt});

        // read keyboard input using try ->
        // to catch any possible error
        const s_command = try readln(gpa);

        // compare strings using the standard library function
        if (std.mem.eql(u8, s_command, "SALIR")) {
            print("Program interrupted. See you later.\n", .{});
            break;
        }

        // print what the user typed
        print("{s}{s}\n", .{ s_prompt, s_command });

        // free the allocated memory
        gpa.free(s_command);
    }
}
