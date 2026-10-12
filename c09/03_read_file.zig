// https://zenofzig.com/book/c9-files.html

const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    // open a file at an absolute path
    const o_file = try std.Io.Dir.openFileAbsolute(
        io,

        "/tmp/instructions.txt",

        .{},
    );

    defer o_file.close(io);

    // use an input buffer
    var a_buff: [4096]u8 = undefined;

    var o_file_reader = o_file.reader(io, &a_buff);

    const n_size = try o_file_reader.interface.readSliceShort(&a_buff);

    print("Read {} bytes.\n", .{n_size});

    print("{s}\n", .{a_buff[0..n_size]});
}
