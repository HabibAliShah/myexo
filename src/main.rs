#![no_std]
#![no_main]

use core::panic::PanicInfo;

#[panic_handler]
fn panic(_info: &PanicInfo) -> ! {
    loop {}
}

#[no_mangle]
pub extern "C" fn _start() -> ! {
    // Write text directly to VGA text buffer at 0xb8000
    let vga = 0xb8000 as *mut u8;
    let msg = b"Hello from a tiny exo-ish kernel!";
    for (i, &b) in msg.iter().enumerate() {
        unsafe {
            *vga.add(i * 2) = b;        // character byte
            *vga.add(i * 2 + 1) = 0x0f; // attribute: bright white on black
        }
    }
    loop {}
}
