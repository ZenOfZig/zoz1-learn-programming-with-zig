// https://zenofzig.com/book/c7-libraries.html

const std = @import("std");

const print = std.debug.print;
const ArrayList = std.ArrayList;

// import the hydro library we wrote
const hydro = @import("./hydro.zig");

const WaterFlow = hydro.WaterFlow;
const HydroTower = hydro.HydroTower;

pub fn main() void {
    // if we have not imported a function
    // explicitly
    // will have to call it using the
    // library prefix
    const n_riverflow = 2.53343;

    const n_flow_rounded = hydro.round2(n_riverflow);

    print("\n{} -> {}\n", .{ n_riverflow, n_flow_rounded });
}
