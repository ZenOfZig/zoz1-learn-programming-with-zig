// https://zenofzig.com/book/c4-while.html

const std = @import("std");
const print = std.debug.print;

pub fn main() void {

    // different magical potions
    const a_lockers =
        [_] // we don't specify the exact number

        []const u8{ // names as literal strings
            "grandma’s syrup", // 0
            "barbecue sauce", // 1
            "lemonade", // 2
            "tabasco", // 3
            "mayonnaise", // 4
            "ketchup", // 5
            // ...
        };

    print("Healing potions in the lockers:\n", .{});

    // index counter
    var n_i: usize = 0;

    // scanning the inventory in search of healing potions:
    while (n_i < a_lockers.len) : (n_i += 1) {

        // retrieve the potion at the current index
        const s_potion = a_lockers[n_i];

        // if it’s barbecue sauce, skip it
        if (n_i == 1) continue;

        // if it’s Tabasco, exit the inventory
        // after Tabasco, it’s all just food
        if (n_i == 3) break;

        print("\tLocker {}: {s}\n", .{ n_i + 1, s_potion });
    }
}
