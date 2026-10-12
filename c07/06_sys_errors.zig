// https://zenofzig.com/book/c7-functions-that-return-errors.html

const std = @import("std");
const print = std.debug.print;

var prng = std.Random.DefaultPrng.init(42);
const rand = prng.random();

// error type
const Failure = error{ Leak, Ungreased, Obstruction };

// tower from the failure point of view
const HTower = struct {
    a_failures: std.ArrayList(Failure),

    fn check_tower(self: *const HTower) bool {
        return self.a_failures.items.len == 0;
    }

    // pure function
    fn has_failure(a_failures_items: []const Failure, err_x: Failure) Failure!bool {
        for (a_failures_items) |err_fail|
            if (err_fail == err_x) return err_fail;

        return false;
    }

    fn get_random_err() Failure {
        return switch (rand.intRangeAtMost(u2, 0, 2)) {
            0 => Failure.Leak,

            1 => Failure.Ungreased,

            2 => Failure.Obstruction,

            else => undefined,
        };
    }

    // failure simulator - method with side effects on the property
    fn create_failure(self: *HTower, o_alloc: std.mem.Allocator) !void {
        const err_fail: Failure = get_random_err();

        if (has_failure(self.a_failures.items, err_fail)) |_|
            try self.a_failures.append(
                o_alloc,

                err_fail,
            )
        else |err_x|
            print("Failure already present {}\n", .{err_x});
    }
};

inline fn get_current_time_ns(io: std.Io) std.Io.Timestamp {
    return std.Io.Clock.now(.awake, io);
}

const N_TOWERS = 20;

const N_DELAY = 3_000_000_000; // every 3 hours (segundos)

// main can return void or a failure
pub fn main(init: std.process.Init) !void {
    print("Wait a moment\n\n", .{});

    const o_alloc = std.heap.page_allocator;

    var a_towers = try std.ArrayList(HTower).initCapacity(o_alloc, N_TOWERS);

    for (0..N_TOWERS) |_| {
        try a_towers.append(o_alloc, HTower{
            .a_failures = std.ArrayList(Failure).empty,
        });
    }

    const io = init.io;
    // time
    var o_start = get_current_time_ns(io);

    while (true) {
        const o_time = get_current_time_ns(io);

        // check every N_DELAY nanoseconds
        if (o_start.durationTo(o_time).toNanoseconds() >= N_DELAY) {
            o_start = o_time;
            // o_time = get_current_time_ns(io);

            // some random failures occur
            for (a_towers.items) |*o_tower| {
                if (rand.intRangeAtMost(u8, 0, 10) >= 9) {
                    try o_tower.create_failure(o_alloc);
                }
            }

            // list all errors
            for (a_towers.items, 0..) |o_tower, n_i|
                if (!o_tower.check_tower())
                    print(
                        "tower {}: {any}\n",

                        .{ n_i + 1, o_tower.a_failures.items },
                    );

            print("\n---------------------------------\n", .{});
        }
    }
}
