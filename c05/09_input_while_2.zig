// https://zenofzig.com/book/c5-keyboard-input.html

const std = @import("std");

const print = std.debug.print;

const stdin = std.fs.File.stdin();

fn readln(s_txt: []u8) ![]const u8 {
    var a_buff: [1024]u8 = undefined;

    var n_len = try stdin.read(&a_buff);
    if (n_len > N_MAX_CHARS) n_len = N_MAX_CHARS;

    std.mem.copyForwards(u8, s_txt, &a_buff[0..N_MAX_CHARS].*);
    return s_txt[0 .. n_len - 1];
}

const s_prompt = "?> ";

const N_MAX_CHARS = 32;

pub fn main() !void {

    // declare a memory allocator for storing input
    const gpa = std.heap.page_allocator;

    // allocate memory once
    // and reuse it in each loop iteration
    const s_txt = try gpa.alloc(u8, N_MAX_CHARS);

    defer gpa.free(s_txt);

    print("To exit the program, type: EXIT and press Enter\n", .{});

    while (true) {

        // print the prompt
        print("{s}", .{s_prompt});

        const s_command = try readln(s_txt);

        // exit if the user types EXIT
        if (std.mem.eql(u8, s_command, "EXIT")) break;

        // print the command
        print("{s}{s}\n", .{ s_prompt, s_command });
    }
}
