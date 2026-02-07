// https://zenofzig.com/book/c5-keyboard-input.html

const std = @import("std");

const print = std.debug.print;

const s_prompt = "?> ";

fn is_sign(c_x: u8) bool {
    switch (c_x) {
        '.', ',', '!', ':', '?' => return true,

        else => return false,
    }
}

fn insert_spaces(o_alloc: std.mem.Allocator, s_txt: []const u8) ![]const u8 {
    var n_extra_spaces: usize = 0;

    // add spaces around punctuation and remove duplicate spaces
    for (s_txt) |c_x| {
        if (is_sign(c_x)) n_extra_spaces += 2;
    }

    var a_buff = try o_alloc.alloc(u8, s_txt.len + n_extra_spaces);

    var a_buff_clean = try o_alloc.alloc(u8, s_txt.len + n_extra_spaces);

    // insert two spaces around each punctuation mark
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

    // free temp buffers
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

pub fn main() !void {

    // declare a memory allocator for storing data
    const gpa = std.heap.page_allocator;

    // memory scope for defer free
    {

        // print the prompt
        print("{s}", .{s_prompt});

        // SIMULATED keyboard input
        const s_command: []const u8 = " Hello, we have a problem. Is anyone there?";

        const s_spaced = try insert_spaces(gpa, s_command);

        defer gpa.free(s_spaced);

        // split the string into words
        const a_words = try split(gpa, s_spaced);

        // free memory used by words
        defer {
            for (a_words) |s_w| gpa.free(s_w);

            gpa.free(a_words);
        }

        // print each word
        for (a_words) |s_w|
            print("{s} ", .{s_w});

        print("\n", .{});
    }

    // }

}
