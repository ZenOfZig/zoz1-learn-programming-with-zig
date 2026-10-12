// https://zenofzig.com/book/c9-directories.html

const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    // get data for the cwd (current working dir)
    const o_cwd = std.Io.Dir.cwd();

    const o_alloc = std.heap.page_allocator;

    // get the real path of "." (current dir) and handle any error
    if (o_cwd.realPathFileAlloc(io, ".", o_alloc)) |s_path| {

        // free the memory of s_path
        // even though in this linear program
        // it would be freed at the end of main
        defer o_alloc.free(s_path);

        print("Path {s}\n", .{s_path});
    } else |err_x| {
        print("Error {any}\n", .{err_x});
    }
}
