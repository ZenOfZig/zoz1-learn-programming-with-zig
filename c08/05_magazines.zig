// https://zenofzig.com/book/c8-generic-structs.html

const std = @import("std");
const print = std.debug.print;

const Metal = enum {
    Iron,
    Steel,
    Copper,

    const N_SIZE: u8 = 1;
};

const Nature = enum {
    Wood,
    Rock,

    const N_SIZE: u8 = 2;
};

// returns a magazine for a given projectile type
fn pack_magazine(T: type) type {
    return struct {

        // capacity depends on projectile size
        const N_MAG_CAPACITY: u8 = 100 / T.N_SIZE;

        a_slots: [N_MAG_CAPACITY]T = undefined,

        l_ammo: std.ArrayListUnmanaged(T) = undefined,

        b_initialized: bool = false,

        fn init(self: *@This()) void {
            self.l_ammo = std.ArrayListUnmanaged(T)
                .initBuffer(&self.a_slots);

            self.b_initialized = true;
        }

        fn load_ammo(self: *@This(), x_item: T) bool {
            if (!self.b_initialized) self.init();

            if (self.l_ammo.items.len == self.a_slots.len) {
                print("No more projectiles fit \n", .{});

                return false;
            }

            self.l_ammo.appendAssumeCapacity(x_item);

            return true;
        }
    };
}

// machine gun that can use different types of magazine
const MachineGun = struct {
    p_magazine: ?*anyopaque = null, // pointer to magazine

    // pointer to anonymous function specific to the magazine type
    fn_empty_mag: ?*const fn (*anyopaque) void = null,

    // insert the magazine
    fn load_mag(self: *@This(), x_mag: anytype) void {

        // we get the type of the magazine
        const T = @TypeOf(x_mag);

        const o_tinfo = @typeInfo(T);

        // minimum contract for a magazine
        if (!@hasField(
            o_tinfo.pointer.child,
            "l_ammo",
        )) return;

        self.p_magazine = x_mag;

        // anonymous function to handle the specific type
        self.fn_empty_mag = struct {
            fn _(p_magazine: *anyopaque) void {
                const p_mag: *o_tinfo.pointer.child =
                    @ptrCast(@alignCast(p_magazine));

                if (!p_mag.*.b_initialized or
                    p_mag.*.l_ammo.items.len == 0)
                    return print("click? (no bullets)\n\n", .{});

                while (p_mag.*.l_ammo.items.len > 0)
                    print(
                        "{s}! ",

                        .{@tagName(p_mag.*.l_ammo.orderedRemove(0))},
                    );

                print("\n", .{});
            }
        }._;
    }

    // fires all projectiles, emptying the magazine
    fn shoot(self: *MachineGun) void {

        // if no magazine, there's no function to fire either
        if (self.fn_empty_mag) |fn_x|
            fn_x(self.p_magazine.?)
        else
            print("clack? (no magazine)\n\n", .{});
    }
};

pub fn main() !void {
    var o_gun = MachineGun{};

    // shoot with no magazine inserted
    o_gun.shoot();

    var o_mag1 = pack_magazine(Metal){};

    var o_mag2 = pack_magazine(Nature){};

    print("Filling the magazines\n", .{});

    const fill_mag = struct {
        fn _(o_m1: anytype, o_m2: anytype) void {
            for (0..100) |_| {
                if (!o_m1.load_ammo(Metal.Iron) or
                    !o_m1.load_ammo(Metal.Steel) or
                    !o_m2.load_ammo(Nature.Rock))
                    break;
            }
        }
    }._;

    // magazines with bullets
    fill_mag(&o_mag1, &o_mag2);

    // magazine 1 inserted
    o_gun.load_mag(&o_mag1);

    o_gun.shoot();

    o_gun.shoot(); // by mistake

    // magazine 2 inserted
    o_gun.load_mag(&o_mag2);

    o_gun.shoot();

    // carga de balas
    fill_mag(&o_mag1, &o_mag2);

    // magazine 1 inserted
    o_gun.load_mag(&o_mag1);

    o_gun.shoot();
}
