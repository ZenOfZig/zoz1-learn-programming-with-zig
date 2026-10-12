const std = @import("std");
const print = std.debug.print;

const clap = @import("clap");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.gpa;

    // Parameter specification: short, long, value type, and help text.
    // `str` is zig-clap's built-in parser for []const u8.
    const params = comptime clap.parseParamsComptime(
        \\ -h,  --help  Print help information
        \\ -a, --age <usize>   Your age as a number. Only accepted between 18 and 120. Default: 33
        \\ -n,  --name <str>  Your name
        \\
    );

    var diag = clap.Diagnostic{};
    var res = clap.parse(clap.Help, &params, clap.parsers.default, init.minimal.args, .{
        .diagnostic = &diag,
        .allocator = allocator,
    }) catch |err| {
        try diag.reportToFile(io, .stderr(), err);
        return err;
    };
    defer res.deinit();

    // --help prints usage and exits.
    if (res.args.help != 0) {
        try clap.helpToFile(io, .stdout(), clap.Help, &params, .{});
        return;
    }

    // --name is required in this demo: bail out if missing.
    const s_name = res.args.name orelse {
        print("error: --name is required\n", .{});
        std.process.exit(1);
    };

    // --age is optional; apply default and validate the range.
    const n_age: usize = res.args.age orelse 33;
    if (n_age < 18) {
        print("error: age too low (must be >= 18)\n", .{});
        std.process.exit(1);
    }
    if (n_age > 120) {
        print("error: age too high (must be <= 120)\n", .{});
        std.process.exit(1);
    }

    print("Hello: {s}, your age: {d}\n", .{ s_name, n_age });
}
