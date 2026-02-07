// https://zenofzig.com/book/c5-keyboard-input.html

const std = @import("std");

const print = std.debug.print;

const stdin = std.fs.File.stdin();

const s_prompt = "?> ";

// read a line of up to 1024 characters and return the content
fn readln(o_alloc: std.mem.Allocator) ![]const u8 {
    var a_input_buffer: [1024]u8 = undefined;

    const n_len = try stdin.read(&a_input_buffer);

    const s_resp = try o_alloc.alloc(u8, n_len - 1);

    std.mem.copyForwards(u8, s_resp, a_input_buffer[0 .. n_len - 1]);

    return s_resp;
}

// convert the contents of s_txt to uppercase and return it
fn uppercase(o_alloc: std.mem.Allocator, s_txt: []const u8) ![]const u8 {

    // allocate space on the heap for the same length as s_txt

    const s_resp = try o_alloc.alloc(u8, s_txt.len);

    // copy all characters from s_txt to s_resp, converting to uppercase
    for (s_txt, 0..) |c_x, n_i| {
        s_resp[n_i] = std.ascii.toUpper(c_x);
    }

    // return the converted string
    return s_resp;
}

pub fn main() !void {

    // declare a memory allocator to store data
    const gpa = std.heap.page_allocator;

    // print the prompt
    print("{s}", .{s_prompt});

    // const s_command = try readln(gpa);
    // to test this step we use SIMULATED input
    const s_command: []const u8 = "Hello! Is anyone there?";

    print("{s}\n", .{s_command});

    // convert the line to uppercase
    const s_command_up = try uppercase(gpa, s_command);

    defer gpa.free(s_command_up);

    // print what the user wrote, now in uppercase
    print("{s}{s}\n", .{ s_prompt, s_command_up });
}
