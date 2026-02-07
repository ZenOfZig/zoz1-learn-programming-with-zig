// https://zenofzig.com/book/c9-directories.html

const std = @import("std");

const print = std.debug.print;

pub fn main() void {

    // get data for the cwd (current working dir)
    const o_cwd = std.fs.cwd();

    // prepare a buffer to hold the response
    var a_buff: [std.fs.max_path_bytes]u8 = undefined;

    // get the real path of "." (current dir) and handle any error
    if (o_cwd.realpath(".", &a_buff)) |s_path| {
        print("Path {s}\n", .{s_path});
    } else |err_x| {
        print("Error {any}\n", .{err_x});
    }
}
