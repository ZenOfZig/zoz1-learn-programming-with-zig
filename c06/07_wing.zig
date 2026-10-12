// https://zenofzig.com/book/c6-errors.html

const std = @import("std");

const print = std.debug.print;

// possible engine errors
const EngineError = error{
    Damaged,
    Autorepairing,
    NotConnected,
};

// errors returned by the Wing
const WingError = error{
    NotEnoughEngines,
};

// union of error types that
// make flight impossible
const CriticalFailure = EngineError || WingError;

// possible engine states
const EngineStatus = enum(i8) {
    failure = -1,
    off = 0,
    on = 1,
    testing = 2,
    autorepairing = 3,
};

// engine as a struct
const DroneEngine = struct {
    var n_total_failed: u8 = 0;

    const N_MAX_RPM: u32 = 8500;

    const N_MIN_HEALTH: u32 = 75;

    e_status: EngineStatus,

    n_health: u8,

    s_key: []const u8,

    n_rpm: u32,

    // the engine on/off button
    fn toggle(self: *DroneEngine) EngineError!void {
        self.e_status = sw: switch (self.e_status) {
            EngineStatus.off => try self.turn_on(),

            // if it’s on, we turn it off
            EngineStatus.on => {
                self.turn_off();

                break :sw self.e_status;
            },

            EngineStatus.testing => EngineStatus.off,

            EngineStatus.autorepairing => EngineStatus.off,

            EngineStatus.failure => EngineStatus.failure,
        };
    }

    // turning off simply cuts the power supply
    fn turn_off(self: *DroneEngine) void {
        self.e_status = .off;

        self.n_rpm = 0;
    }

    // function that checks whether the conditions
    // to be able to start the engine are met
    fn turn_on(self: *DroneEngine) EngineError!EngineStatus {
        if (self.n_health > DroneEngine.N_MIN_HEALTH) {

            // the engine turns on
            self.e_status = EngineStatus.on;

            self.n_rpm = DroneEngine.N_MAX_RPM * self.n_health / 100;
        } else if (self.n_health > 20) {

            // the engine attempts self-repair
            self.e_status = EngineStatus.autorepairing;

            self.n_rpm = DroneEngine.N_MAX_RPM * self.n_health / 100;

            DroneEngine.n_total_failed += 1;

            return EngineError.Autorepairing;
        } else {

            // failure
            self.e_status = EngineStatus.failure;

            self.n_rpm = 0;

            DroneEngine.n_total_failed += 1;

            return EngineError.Damaged;
        }

        return self.e_status;
    }

    fn set_rpm(self: *DroneEngine, n_rpm: u32) bool {
        if (self.e_status != EngineStatus.on and
            self.e_status != EngineStatus.testing) return false;

        self.n_rpm = if (n_rpm > DroneEngine.N_MAX_RPM)
            DroneEngine.N_MAX_RPM
        else if (n_rpm < 0) 0 else n_rpm;

        return true;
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

// all available engines
const a_all_engines = [_]DroneEngine{
    DroneEngine{ .s_key = "E1", .n_health = 100, .n_rpm = 0, .e_status = .off },

    DroneEngine{ .s_key = "E2", .n_health = 95, .n_rpm = 0, .e_status = .off },

    DroneEngine{ .s_key = "E3", .n_health = 100, .n_rpm = 0, .e_status = .off },

    DroneEngine{ .s_key = "E6", .n_health = 0, .n_rpm = 0, .e_status = .off },

    DroneEngine{ .s_key = "E4", .n_health = 98, .n_rpm = 0, .e_status = .off },

    DroneEngine{ .s_key = "E5", .n_health = 60, .n_rpm = 0, .e_status = .off },
};

// slots to mount the engines
const a_placeholders: [4]DroneEngine = @splat(DroneEngine{
    .s_key = "EMPTY",

    .n_health = 0,

    .n_rpm = 0,

    .e_status = .failure,
});

// Wing as a struct
const Wing = struct {

    // all engines will be mounted in their slots
    a_engines: [4]DroneEngine = a_placeholders,

    // mount the engines on the wing
    fn mount_engines(self: *Wing, a_engines2mount: *const [4]DroneEngine) void {
        for (&self.a_engines, 0..) |_, n_i| {
            self.a_engines[n_i] = a_engines2mount[n_i];
        }
    }

    // turning on the wing may result in a critical error
    // or return nothing -> !void
    fn turn_on(self: *Wing) CriticalFailure!void {

        // reset errors when turning on the wing
        DroneEngine.n_total_failed = 0;

        // if there is any critical failure
        // we turn off all previously started engines
        errdefer {
            for (&self.a_engines, 0..) |*o_engine, n_i| {
                if (o_engine.e_status == .on) {
                    o_engine.turn_off();

                    print("Turning off engine: {}\n", // reports shutdown

                        .{n_i + 1});
                }
            }
        }

        for (&self.a_engines, 0..) |*o_engine, n_i| {
            if (o_engine.e_status == .off) {
                o_engine.toggle() catch |errx| {
                    print("At Engine Socket: {} ERR: {}\n", // reports

                        .{ n_i + 1, errx });
                };
            }
        }

        // if any engine fails, we return the error
        // the wing needs all 4 engines to be able to fly
        // with the weight of the player and 1KR
        if (DroneEngine.n_total_failed > 0)
            return WingError.NotEnoughEngines;
    }

    // print the state of the engines
    fn show_state(self: *Wing) void {
        print("-------------------------------------------------\n", .{});

        for (&self.a_engines) |*o_engine| {
            print("{f}\n", .{o_engine});
        }

        print("\n{} failures\n", .{DroneEngine.n_total_failed});

        print("-------------------------------------------------\n", .{});
    }

    // engine speed control
    fn set_rpm_by_id(self: *Wing, n_engine: usize, n_rpm: u32) void {
        const n_engine_ix = if (n_engine < 1)
            0
        else if (n_engine > self.a_engines.len)
            self.a_engines.len - 1
        else
            n_engine - 1;

        _ = &self.a_engines[n_engine_ix].set_rpm(n_rpm);
    }
};

// we have function calls that return errors
// but we handle them with if; if we used try
// we would need to use !void
pub fn main() void {

    // the empty wing
    var o_wing = Wing{};

    // show the empty wing
    o_wing.show_state();

    // mount 4 of the available engines
    o_wing.mount_engines(a_all_engines[0..4]);

    // show the state of the wing
    o_wing.show_state();

    // turn on the wing
    if (o_wing.turn_on()) |_| {

        // if there are no errors
        // we try to adjust the speed of an engine
        o_wing.set_rpm_by_id(2, 5000);

        // if there is an error, we show it
    } else |err_wing| print("Wing ERROR: {}\n", .{err_wing});

    o_wing.show_state();
}
