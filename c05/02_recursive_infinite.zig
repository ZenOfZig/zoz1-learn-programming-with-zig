// https://zenofzig.com/book/c5-where-are-the-bytes.html

fn infinite_loop() void {
    infinite_loop();
}

pub fn main() void {
    infinite_loop();
}
