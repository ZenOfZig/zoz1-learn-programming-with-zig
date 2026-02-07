// https://zenofzig.com/book/c6-unions.html

const std = @import("std");

const print = std.debug.print;

// possible engine errors
const EngineError = error{ Damaged, Autorepairing, NotConnected };

// possible engine states
const EngineStatus = enum(i8) {
    failure = -1,
    off = 0,
    on = 1,
    testing = 2,
    autorepairing = 3,
};

// engine as struct
const DroneEngine = struct {
    var n_total_failed: u8 = 0;

    const N_MAX_RPM: u32 = 8500;

    const N_MIN_HEALTH: u32 = 75;

    e_status: EngineStatus,

    n_health: u8,

    s_key: []const u8,

    n_rpm: u32,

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

const EngineSocket = union(enum) {
    engine: DroneEngine,

    empty: bool,

    // what we print depends on the data type
    pub fn format(self: EngineSocket, writer: anytype) !void {
        switch (self) {
            .engine => |o_eng| {
                try writer.print("{f}", .{o_eng});
            },

            .empty => {
                try writer.print("-=EMPTY=-", .{});
            },
        }
    }
};

const Wing = struct {
    const N_ENGINE_SOCKETS: u8 = 4;

    // at the start, we have 4 engine slots
    a_sockets: [Wing.N_ENGINE_SOCKETS]EngineSocket = .{
        EngineSocket{
            .empty = true,
        },
    } ** Wing.N_ENGINE_SOCKETS,

    // mount the engines on the wing
    fn mount_engines(self: *Wing, a_engines2mount: []const DroneEngine) void {

        // go through all the sockets
        for (0..Wing.N_ENGINE_SOCKETS) |n_i| {

            // if there's an engine to mount, otherwise leave empty
            self.a_sockets[n_i] = if (n_i < a_engines2mount.len)
                .{ .engine = a_engines2mount[n_i] }
            else
                .{ .empty = true };
        }
    }

    // print the state of the engines
    fn show_state(self: *Wing) void {
        print("-------------------------------------------------\n", .{});

        for (&self.a_sockets) |*o_engine_socket| {
            print("{f}\n", .{o_engine_socket});
        }

        print("\n{} failures\n", .{DroneEngine.n_total_failed});
    }
};

// all available engines
const a_all_engines = [_]DroneEngine{
    DroneEngine{ .s_key = "E1", .n_health = 100, .n_rpm = 0, .e_status = .off },

    DroneEngine{ .s_key = "E2", .n_health = 95, .n_rpm = 0, .e_status = .off },

    DroneEngine{ .s_key = "E3", .n_health = 100, .n_rpm = 0, .e_status = .off },

    DroneEngine{ .s_key = "E4", .n_health = 98, .n_rpm = 0, .e_status = .off },
};

pub fn main() void {

    // the empty wing
    var o_wing = Wing{};

    // show the empty wing
    o_wing.show_state();

    // mount 4 of the available engines
    o_wing.mount_engines(a_all_engines[0..2]);

    // show the state of the wing
    o_wing.show_state();
}
