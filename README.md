# MVME Sandbox

Bare-metal Motorola 68060 assembly experiments for a Motorola MVME single board
computer. This is a scratchpad for exploring the hardware, firmware syscalls, and
peripherals on the board.

## What's here

- **mvme_syscalls.as** — Reusable syscall definitions for the MVME Bug/monitor
  firmware (`TRAP #15` interface). Covers console I/O, disk, network, RTC,
  board ID, and more.
- **test.as** — Framebuffer write test. Writes pixel data to a VME graphics
  add-on card via its host interface at `0xF0E00000`. The card had a TI DSP and
  exposed a command-based API for drawing operations (the exact card name escapes
  me).
- **check_version.as** — Reads the 68060 Processor Configuration Register (PCR)
  and prints the CPU identifier and revision.
- **hello_world.as** — Minimal hello world stub.

## Building

Requires the `m68k-elf` GNU cross-toolchain (`m68k-elf-as`, `m68k-elf-objcopy`,
`m68k-elf-objdump`).

```
make
```

This assembles the source into an ELF binary (`a.out`) and converts it to
Motorola S-Record format (`a.srec`) relocated to address `0x4000` for loading
via the Bug monitor.

## Hardware

- **CPU**: Motorola 68060
- **Bus**: VME (VERSAmodule Eurocard)
- **Firmware**: MVME Bug monitor providing runtime services via `TRAP #15`
