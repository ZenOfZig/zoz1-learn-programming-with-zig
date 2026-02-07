// https://zenofzig.com/book/c4-recursive-functions.html
// const std = @import("std");
// const print = std.debug.print;

fn infinite_loop() void {
    infinite_loop();
}

pub fn main() void {
    infinite_loop();
}
