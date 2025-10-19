#!/usr/bin/env bash
set -euo pipefail
cargo +nightly bootimage
qemu-system-x86_64 -drive format=raw,file=target/x86_64-unknown-none/debug/bootimage-myexo.bin
