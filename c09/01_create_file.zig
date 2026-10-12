// https://zenofzig.com/book/c9-files.html

const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    // shouln't work, try /tmp/
    const s_dir = "/";

    const s_filename = "instructions.txt";

    const s_path = s_dir ++ s_filename;

    if (std.Io.Dir.createFileAbsolute(
        io,

        s_path,

        .{},
    )) |o_fx| {

        // we defer closing the file
        defer o_fx.close(io);

        print("File created\n", .{});
    } else |err_x| {

        // if there is an error, print it
        print(
            "Could not create file. Err: {s}.\n",

            .{@errorName(err_x)},
        );
    }
}
