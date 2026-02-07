const std = @import("std");
const print = std.debug.print;

const argsparse = @import("argonaut");

// if you run: zig build , without .fingerprint in build.zig.zon
// you will get an error like:
// missing top-level 'fingerprint ' field; suggested value: ...
// just copy-paste that value into the zon file

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    // Create a parser with a program name and description
    const parser = try argsparse.newParser(
        allocator,
        "Argdemo",
        "Just a demo application",
    );
    defer parser.deinit();

    var name_opts = argsparse.Options{
        .required = true,
        .help = "Your name",
    };

    const s_name = try parser.string(
        "n",
        "name",
        &name_opts,
    );

    // create a function to validate the age
    const fn_validate_age = struct {

        // *const fn (args: []const []const u8) anyerror!void;
        fn _(args: []const []const u8) !void {
            if (args.len == 0 or args.len > 1) return;

            const n_age = std.fmt.parseInt(
                i64,
                args[0],
                10,
            ) catch return error.InvalidNumber;

            if (n_age < 18)
                return error.AgeTooLow
            else if (n_age > 120) return error.AgeTooHigh else return;
        }
    }._;

    var age_opts = argsparse.Options{
        .required = false,
        .help = "Your age as a number. Only accepted between 18 and 120",
        .default_int = 33,
        .validate = fn_validate_age,
    };

    const n_age = try parser.int(
        "a",
        "age",
        &age_opts,
    );

    const args = try std.process.argsAlloc(allocator);

    defer std.process.argsFree(allocator, args);

    _ = parser.parse(args) catch {
        const usage_text = try parser.usage(null);
        defer allocator.free(usage_text);
        std.debug.print("{s}", .{usage_text});
        std.process.exit(1);
    };

    print("Hello: {s}, your age: {d} \n", .{
        s_name.*,
        n_age.*,
    });
}
