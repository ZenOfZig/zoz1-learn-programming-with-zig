// https://zenofzig.com/book/c9-files.html

const std = @import("std");
const print = std.debug.print;

pub fn main() !void {

    // open a file at an absolute path
    const o_file = try std.fs.openFileAbsolute(
        "/tmp/instructions.txt",

        .{},
    );

    defer o_file.close();

    // use an input buffer
    var a_buff: [4096]u8 = undefined;

    const n_size = try o_file.read(&a_buff);

    print("Read {} bytes.\n", .{n_size});

    print("{s}\n", .{a_buff[0..n_size]});
}
