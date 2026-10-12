// https://zenofzig.com/book/c5-keyboard-input.html

const std = @import("std");

const print = std.debug.print;

const stdin = std.Io.File.stdin();

fn readln(io: std.Io, s_txt: []u8) ![]const u8 {
    var a_buff: [1024]u8 = undefined;

    var o_reader = stdin.reader(io, &a_buff);

    const s_line = try o_reader.interface.takeDelimiterExclusive('\n');
    const n_len = if (s_line.len > N_MAX_CHARS) N_MAX_CHARS else s_line.len;

    std.mem.copyForwards(u8, s_txt, s_line[0..n_len]);
    // or -> std.mem.copyForwards(u8, s_txt, &a_buff[0..N_MAX_CHARS].*);
    return s_txt[0..n_len];
}

const s_prompt = "?> ";

const N_MAX_CHARS = 16;

pub fn main(init: std.process.Init) !void {
    const io = init.io;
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

        const s_command = try readln(io, s_txt);

        // exit if the user types EXIT
        if (std.mem.eql(u8, s_command, "EXIT")) break;

        // print the command
        print("{s}{s}\n", .{ s_prompt, s_command });
    }
}
