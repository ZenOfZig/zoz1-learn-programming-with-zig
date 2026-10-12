const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const s_dir = "/";

    // open the directory
    var o_dir = std.Io.Dir.openDirAbsolute(
        io,
        s_dir,
        // flag needed to iterate over the dir
        .{ .iterate = true },
    ) catch |err_x| {

        // if it doesn't exist or another error occurs:
        print("Error: {s} \n", .{@errorName(err_x)});
        return;
    };

    // close the dir
    defer o_dir.close(io);

    // iterator to go through directory entries
    var i_dir = o_dir.iterateAssumeFirstIteration();

    // while there are entries, print them
    while (try i_dir.next(io)) |o_entry| {
        print("{s}\n", .{o_entry.name});
    }
}
