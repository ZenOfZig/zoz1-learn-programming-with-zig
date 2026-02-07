// https://zenofzig.com/book/c9-files.html

const std = @import("std");
const print = std.debug.print;

pub fn main() !void {

    // create a file at an absolute path
    const o_file = try std.fs.createFileAbsolute(
        "/tmp/instructions.txt",

        .{},
    );

    defer o_file.close();

    const n_size = try o_file.write(
        \\ Hello,
        \\ These are the instructions
        \\ to duplicate a cube.
        \\ You’ll have to think in 3 dimensions.
        \\
        \\ Look at the formula for the volume of a cube: V = a³
        \\ The volume of the double cube is: V₂ = 2(a)³
        \\
        \\ To get the new side a₂
        \\ we know that a₂³ = 2(a³)
        \\ a₂ = ³√(2a³)
        \\ a₂ = a ³√2
        \\
        \\ This cube root of 2 is not a rational number,
        \\ it cannot be constructed with ruler and compass, with them
        \\ you can only construct lengths using addition, subtraction,
        \\ multiplication, division, and square roots.
        \\ But not cube roots.
        \\
        \\ Now, leave immediately through the entrance door.
        \\ It closes after 60 seconds.
        \\ If you exit through the other door,
        \\ you won’t remember any of this.
        \\ Thank the crow.
    );

    print("Wrote {} bytes\n", .{n_size});
}
