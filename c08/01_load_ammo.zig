// https://zenofzig.com/book/c8-generics.html

const std = @import("std");
const print = std.debug.print;

// arrowheads made of different materials
const Proyectile = enum {
    Wood,
    Iron,
    Steel,

    Copper,
    Rock,
};

// the primitive machine gun
const MachineGun = struct {
    a_magazine: [100]Proyectile = undefined,

    l_ammo: std.ArrayListUnmanaged(Proyectile) = .empty,

    fn init(self: *MachineGun) void {
        self.l_ammo = std.ArrayListUnmanaged(Proyectile).initBuffer(&self.a_magazine);
    }

    // load different amounts/types of ammo
    fn load_ammo(self: *MachineGun, x_ammo: anytype) void {

        // anonymous function only accessible within this scope
        const load_single = struct {
            fn _(o_me: *MachineGun, x_bullet: anytype) void {
                if (o_me.l_ammo.capacity == o_me.l_ammo.items.len)
                    print("No more room\n", .{})
                else if (@TypeOf(x_bullet) == Proyectile)
                    o_me.l_ammo.appendAssumeCapacity(x_bullet)
                else
                    print("Can't shoot that!\n", .{});
            }
        }._;

        // if it's an array, load all elements
        switch (@typeInfo(@TypeOf(x_ammo))) {
            .array => for (x_ammo) |o_bullet| load_single(self, o_bullet),

            else => load_single(self, x_ammo),
        }
    }

    // fire all projectiles
    fn shoot(self: *MachineGun) void {
        while (self.l_ammo.items.len > 0) {
            const o_bullet = self.l_ammo.pop();

            print("{any}\n", .{o_bullet});
        }
    }
};

pub fn main() !void {
    var o_mgun = MachineGun{};

    o_mgun.init();

    // load a single projectile
    o_mgun.load_ammo(Proyectile.Iron);

    // load something found on the ground
    o_mgun.load_ammo("Something found on the ground");

    // load a belt of projectiles
    o_mgun.load_ammo([_]Proyectile{ .Copper, .Rock, .Steel });

    // fire
    o_mgun.shoot();
}
