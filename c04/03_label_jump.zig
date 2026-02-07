// https://zenofzig.com/book/c4-jump-to-a-label.html

const std = @import("std");
const print = std.debug.print;

// print the header
fn print_header() void {
    print("\n", .{});
    print("  ╔════════════════════════════╗\n", .{});
    print("  ║         HIGH SCORES        ║\n", .{});
    print("  ║____________________________║\n", .{});
}

// only print the table footer

fn print_footer() void {
    print("  ╚════════════════════════════╝\n", .{});
}

const N_MAX_SCORE = 10000;

// this one is fun but very jumpy
pub fn main() void {
    const a_scores = [_]u16{ 9000, 8000, 5000, 4200, 3800 };

    print_header();

    // initialize the index to the first position
    var n_i: u8 = 0;

    loop: switch (a_scores[n_i]) {

        // in this branch we handle all score cases:
        0...N_MAX_SCORE => |n_x| {

            // print the index and the score
            print("  ║ {}º |       {}   pts      ║\n", .{ n_i + 1, n_x });

            // if the index is smaller than the array length
            if (n_i < a_scores.len - 1) {

                // increment the index for the next iteration
                n_i += 1;

                // jump to the switch label with the updated score
                continue :loop a_scores[n_i];
            }

            // if the index exceeds the array positions, we exit
        },

        // if the scores were higher than N_MAX_SCORE
        // exit -> it’s impossible, someone’s cheating
        else => unreachable,
    }

    print_footer();
}
