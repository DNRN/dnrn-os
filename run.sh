#!/bin/bash

set -e

# Build the project first
cargo build --release --target ./16bit_target.json -Zbuild-std=core -Zbuild-std-features=compiler-builtins-mem

# Convert ELF to raw binary
rust-objcopy -O binary \
    target/16bit_target/release/learnix-os \
    target/16bit_target/release/learnix-os.bin

# Run in QEMU
qemu-system-x86_64 -drive format=raw,file=target/16bit_target/release/learnix-os.bin
