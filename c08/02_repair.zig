// https://zenofzig.com/book/c8-generic-recursion.html

const std = @import("std");
const print = std.debug.print;

const Stats = struct {

    // assign a type to its max value
    n_health: u7 = std.math.maxInt(u7), //... n_strength etc
};

const Finger = struct { o_stats: Stats = Stats{} };

const HPalm = struct { o_stats: Stats = Stats{} };

const HandParts = union(enum) { finger: Finger, palm: HPalm };

const Hand = struct {
    o_stats: Stats = Stats{},

    b_right: bool = false,

    a_children: [3]HandParts = .{
        .{ .finger = Finger{} },

        .{ .finger = Finger{} },

        .{ .palm = HPalm{} },
    },
};

const Proyectile = enum { Wood, Rock };

// generic function repairs any part
fn repair(p_item: anytype) void {
    const T = @TypeOf(p_item.*);

    const o_tinfo = @typeInfo(T);

    // if it's an array, iterate over children
    if (o_tinfo == .array) {
        if (p_item.len == 0) return;

        for (p_item) |*o_item| {
            switch (o_item.*) {

                // without inline, the compiler creates a single else
                inline else => |*o_val| repair(o_val),

                // capture pointer to value
            }
        }
    } else if (@hasField(T, "o_stats")) {
        const n_current_health = p_item.*.o_stats.n_health;

        if (n_current_health < std.math.maxInt(@TypeOf(n_current_health))) {
            print("{s} is damaged, at: {}pts, Manitas repairs it.\n", .{
                @typeName(T),

                p_item.*.o_stats.n_health,
            });

            p_item.*.o_stats.n_health +|= 100;
        }

        if (@hasField(T, "a_children")) {

            // recursive call to repair children
            repair(&p_item.a_children);
        }
    } else {
        print("{any} is not a repairable part\n", .{T});
    }
}

pub fn main() !void {
    var o_right_hand = Hand{
        .o_stats = Stats{
            .n_health = 60,
        },

        .b_right = true,
    };

    o_right_hand.a_children[1]
        .finger.o_stats.n_health = 10;

    var o_proyectile = Proyectile.Rock;

    // generic repair
    repair(&o_right_hand);

    repair(&o_proyectile);
}
