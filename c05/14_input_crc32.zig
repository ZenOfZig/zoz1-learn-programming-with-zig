// https://zenofzig.com/book/c5-keyboard-input.html

const std = @import("std");

const print = std.debug.print;

const stdin = std.Io.File.stdin();

const s_prompt = "?> ";

const crc32 = std.hash.Crc32;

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

// convert the content s_txt to uppercase and return it
fn uppercase(o_alloc: std.mem.Allocator, s_txt: []const u8) ![]const u8 {

    // we allocate space on the heap for the same size as s_txt
    const s_resp = try o_alloc.alloc(u8, s_txt.len);

    // copy all characters from s_txt in uppercase to s_resp
    for (s_txt, 0..) |c_x, n_i| {
        s_resp[n_i] = std.ascii.toUpper(c_x);
    }

    // return the converted string
    return s_resp;
}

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

fn is_sign(c_x: u8) bool {
    switch (c_x) {
        '.', ',', '!', ':', '?' => return true,

        else => return false,
    }
}

fn insert_spaces(o_alloc: std.mem.Allocator, s_txt: []const u8) ![]const u8 {
    var n_extra_spaces: usize = 0;

    // insert two spaces around the punctuation marks
    for (s_txt) |c_x| {
        if (is_sign(c_x)) n_extra_spaces += 2;
    }

    var a_buff = try o_alloc.alloc(u8, s_txt.len + n_extra_spaces);

    var a_buff_clean = try o_alloc.alloc(u8, s_txt.len + n_extra_spaces);

    // add spaces around accepted punctuation marks
    var n_idx: usize = 0;

    for (s_txt) |c_x| {
        if (is_sign(c_x)) {
            a_buff[n_idx] = ' ';

            n_idx += 1;

            a_buff[n_idx] = c_x;

            n_idx += 1;

            a_buff[n_idx] = ' ';

            n_idx += 1;
        } else {
            a_buff[n_idx] = c_x;

            n_idx += 1;
        }
    }

    const n_last: usize = n_idx;

    n_idx = 0;

    for (a_buff[0..n_last], 0..) |c_x, n_i| {
        switch (c_x) {
            ' ' => {
                if (n_i > 0 and a_buff[n_i - 1] != ' ') {
                    a_buff_clean[n_idx] = c_x;

                    n_idx += 1;
                }
            },

            else => {
                a_buff_clean[n_idx] = c_x;

                n_idx += 1;
            },
        }
    }

    const s_resp: []u8 = try o_alloc.alloc(u8, n_idx);

    std.mem.copyForwards(u8, s_resp, a_buff_clean[0..n_idx]);

    // free temporary buffers
    o_alloc.free(a_buff);

    o_alloc.free(a_buff_clean);

    return s_resp;
}

fn count_words(s_txt: []const u8) usize {
    var n_tokens: usize = 1;

    for (s_txt) |c_x| {
        if (c_x == ' ')
            n_tokens += 1;
    }

    return n_tokens;
}

fn split(o_alloc: std.mem.Allocator, s_txt: []const u8) ![][]u8 {
    const n_tokens = count_words(s_txt);

    const a_words = try o_alloc.alloc([]u8, n_tokens);

    var n_word: usize = 0;

    var n_last: usize = 0;

    for (s_txt, 0..) |c_x, n_i| {
        switch (c_x) {
            ' ' => {
                if (n_i > n_last) {
                    a_words[n_word] = try o_alloc.alloc(u8, n_i - n_last);

                    @memcpy(a_words[n_word], s_txt[n_last..n_i]);

                    n_word += 1;
                }

                n_last = n_i + 1;
            },

            else => {},
        }
    }

    if (n_last < s_txt.len) {
        a_words[n_word] = try o_alloc.alloc(u8, s_txt.len - n_last);

        @memcpy(a_words[n_word], s_txt[n_last..]);

        n_word += 1;
    }

    return a_words[0..n_word];
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    // declare a memory allocator to store data
    const gpa = std.heap.page_allocator;

    // input/output loop until program exits
    while (true) {
        {

            // print the prompt
            print("{s}", .{s_prompt});

            // read input from the keyboard
            const s_command = try readln(io, gpa);

            // free the memory used by the command after it's used
            defer gpa.free(s_command);

            // convert the line to uppercase
            const s_command_up = try uppercase(gpa, s_command);

            defer gpa.free(s_command_up);

            const s_command_filtered = try filter(gpa, s_command_up);

            const s_spaced = try insert_spaces(gpa, s_command_filtered);

            defer gpa.free(s_spaced);

            // separate the words
            const a_words = try split(gpa, s_spaced);

            defer {
                for (a_words) |s_w| gpa.free(s_w);

                gpa.free(a_words);
            }

            // print the crc32 of each word
            for (a_words) |s_w|
                print("{X} ", .{crc32.hash(s_w)});

            // print("{s} ", .{s_w});
            print("\n", .{});
        }
    }
}
