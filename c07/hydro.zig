const std = @import("std");

var prng = std.Random.DefaultPrng.init(42);
const rand = prng.random();

// a tower with oscillating buckets
pub const HydroTower = struct {
    const N_EFFICIENCY_PER_METER: f32 = 0.91;

    n_efficiency_per_meter: ?f32, // optional

    n_height: f32,

    pub fn lift_water(
        self: *const HydroTower,
        n_input: ?f32,
    ) struct { f32, f32 } {
        return .{
            (n_input orelse 0) * std.math.pow(
                f32,
                self.n_efficiency_per_meter orelse
                    HydroTower.N_EFFICIENCY_PER_METER,
                self.n_height,
            ),

            self.n_height,
        };
    }

    // simulate a tower height built between 3.5 and 5m
    pub fn get_height_btw(n_min: f32, n_max: f32) f32 {
        return round2(get_rand(
            n_min,

            n_max,
        ));
    }
};

// river flow carried to the tower
pub const WaterFlow = struct {
    n_liters_per_second: f32,

    pub fn get_fps(self: *const WaterFlow) f32 {
        const n_min = self.n_liters_per_second * 0.90;

        return round2(get_rand(
            n_min,

            self.n_liters_per_second,
        ));
    }
};

// inline function to round to 2 decimals
pub inline fn round2(n_x: f32) f32 {
    return @floor(100 * n_x) / 100;
}

// inline function to get a random number between n_min and n_max
inline fn get_rand(n_min: f32, n_max: f32) f32 {
    return rand.float(f32) * (n_max - n_min) + n_min; // 0.16.0
}
