// https://zenofzig.com/book/c6-structs.html

const std = @import("std");
const print = std.debug.print;

const EngineStatus = enum(i8) {
    failure = -1,
    off = 0,
    on = 1,
    testing = 2,
    autorepairing = 3,
};

const DroneEngine = struct {
    var n_total_failed: u8 = 0;

    const N_MAX_RPM: u32 = 8500;

    const N_MIN_HEALTH: u32 = 75;

    e_status: EngineStatus,

    n_health: u8,

    s_key: []const u8,

    n_rpm: u32,

    // the engine on/off button
    fn toggle(self: *DroneEngine) void {
        self.e_status = sw: switch (self.e_status) {
            EngineStatus.off => self.turn_on(),

            // if it’s on turn it off
            EngineStatus.on => {
                self.e_status = EngineStatus.off;

                self.n_rpm = 0;

                break :sw self.e_status;
            },

            EngineStatus.testing => EngineStatus.off,

            EngineStatus.autorepairing => EngineStatus.off,

            EngineStatus.failure => EngineStatus.failure,
        };
    }

    // function that checks whether the conditions
    // to start the engine are met
    fn turn_on(self: *DroneEngine) EngineStatus {
        if (self.n_health > DroneEngine.N_MIN_HEALTH) {

            // the engine turns on
            self.e_status = EngineStatus.on;

            self.n_rpm = DroneEngine.N_MAX_RPM * self.n_health / 100;
        } else if (self.n_health > 20) {

            // the engine attempts self-repair
            self.e_status = EngineStatus.autorepairing;

            self.n_rpm = DroneEngine.N_MAX_RPM * self.n_health / 100;

            DroneEngine.n_total_failed += 1;
        } else {

            // failure
            self.e_status = EngineStatus.failure;

            self.n_rpm = 0;

            DroneEngine.n_total_failed += 1;
        }

        return self.e_status;
    }

    // method that formats the struct and is invoked
    // automatically when we print it
    pub fn format(self: DroneEngine, writer: anytype) !void {
        try writer.print(
            \\Engine {s}:
            \\  * rpm: {}
            \\  * health: {}
            \\  * status: {s}
        , .{
            self.s_key,

            self.n_rpm,

            self.n_health,

            @tagName(self.e_status),
        });
    }
};

pub fn main() void {

    // all engines connected for the test
    var a_engines: [6]DroneEngine = .{
        DroneEngine{ .s_key = "E1", .n_health = 100, .n_rpm = 0, .e_status = .off },

        DroneEngine{ .s_key = "E2", .n_health = 95, .n_rpm = 0, .e_status = .off },

        DroneEngine{ .s_key = "E3", .n_health = 100, .n_rpm = 0, .e_status = .off },

        DroneEngine{ .s_key = "E4", .n_health = 98, .n_rpm = 0, .e_status = .off },

        DroneEngine{ .s_key = "E5", .n_health = 60, .n_rpm = 0, .e_status = .off },

        DroneEngine{ .s_key = "E6", .n_health = 0, .n_rpm = 0, .e_status = .off },
    };

    // engine startup test

    for (&a_engines) |*o_engine| {
        if (o_engine.e_status == .off)
            o_engine.toggle();

        // using {f}, the format method we defined
        // will be used automatically
        print("{f}\n", .{o_engine});
    }

    print("\nThere have been {} failures\n", .{DroneEngine.n_total_failed});
}
