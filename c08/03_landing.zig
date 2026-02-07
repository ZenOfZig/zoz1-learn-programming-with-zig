// https://zenofzig.com/book/c8-checking-for-fields-with-hasfield.html

const std = @import("std");
const print = std.debug.print;

fn get_landing_spot(T: type, x_spot: T) struct { i8, i8, i8 } {
    return .{
        x_spot.n_x,

        x_spot.n_y,

        x_spot.n_z,
    };
}

const Ground = struct { n_x: i8, n_y: i8, n_z: i8, n_area: i8 };

const Stake = struct { n_x: i8, n_y: i8, n_z: i8 };

const Water = struct { n_x: i8, n_y: i8, n_z: i8, n_area: i8 };

const o_juanelo = .{
    .n_x = 4,

    .n_y = 5,

    .n_z = 0,
};

pub fn main() !void {
    const t_landing_spots = .{
        Ground{
            .n_x = 1,
            .n_y = 2,
            .n_z = 0,
            .n_area = 4,
        },

        Ground{
            .n_x = 4,
            .n_y = 4,
            .n_z = 0,
            .n_area = 2,
        },

        Stake{
            .n_x = 4,
            .n_y = 5,
            .n_z = 5,
        },

        Water{
            .n_x = 5,
            .n_y = 1,
            .n_z = 0,
            .n_area = 4,
        },
    };

    var o_land = get_landing_spot(@TypeOf(t_landing_spots[0]), t_landing_spots[0]);

    inline for (t_landing_spots, 0..) |o_spot, n_i| {
        if (n_i == 0) continue;

        //check the distance
        if ((@abs(o_spot.n_x - o_juanelo.n_x) <= @abs(o_land.@"0" - o_juanelo.n_x)) and
            (@abs(o_spot.n_y - o_juanelo.n_y) <= @abs(o_land.@"1" - o_juanelo.n_y)))
            o_land = get_landing_spot(@TypeOf(o_spot), o_spot);
    }

    print("Landing on: {any}\n", .{o_land});
}
