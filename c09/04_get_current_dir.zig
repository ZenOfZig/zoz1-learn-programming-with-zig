// https://zenofzig.com/book/c9-directories.html

const std = @import("std");

const print = std.debug.print;

pub fn main(init: std.process.Init) void {
    const io = init.io;

    const o_cwd = std.Io.Dir.cwd();
    // prepare a buffer to hold the response
    var a_buff: [std.fs.max_path_bytes]u8 = undefined;

    // get the real path of "." (current dir) and handle any error
    if (o_cwd.realPathFile(io, ".", &a_buff)) |n_len| {
        print("Path {s}\n", .{a_buff[0..n_len]});
    } else |err_x| {
        print("Error {any}\n", .{err_x});
    }
}
