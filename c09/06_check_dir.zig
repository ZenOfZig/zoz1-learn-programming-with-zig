// https://zenofzig.com/book/c9-directories.html

const std = @import("std");
const print = std.debug.print;

fn check_dir(io: std.Io, s_dir: []const u8) !void {
    var o_dir = try std.Io.Dir.openDirAbsolute(
        io,
        s_dir,
        .{},
    );
    defer o_dir.close(io);

    try o_dir.access(io, ".", .{});
}

pub fn main(init: std.process.Init) void {
    const io = init.io;

    const s_dir = "/root/";

    const s_msg = if (check_dir(io, s_dir))
        "Exists"
    else |err_x|
        @errorName(err_x);

    print("{s}\n", .{s_msg});
}
