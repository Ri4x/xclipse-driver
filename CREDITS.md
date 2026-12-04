# Credits and provenance

This project is an independent continuation for the Galaxy S24 FE/Xclipse 940.
It is not an official Samsung, AMD, Mesa, GameNative or JimVulkan project.

## Direct technical basis

- **JimVulkan — `radv-xclipse`**: the main RADV port for Samsung Xclipse GPUs.
  The upstream project is MIT licensed. This repository retains its notices and
  credits JimVulkan in the driver history and documentation.
- **yoro1836**: Xclipse 940 bring-up used in the original `radv-xclipse` branch,
  including the initial 940 identification and register/prefetch adaptations.
- **Matheus-TestUser1 — `Xclipse940-RADV`**: independent 940 bring-up and
  hardware observations used as a read-only reference.
- **Mesa / RADV / ACO**: the upstream Vulkan driver, compiler and supporting
  code. Individual files retain their original Mesa licenses and notices.
- **Samsung r12s kernel source**: GPL-licensed `sgpu` implementation and DRM UAPI
  used for clean-room hardware analysis; no proprietary Samsung userspace code is
  copied.

## Supporting projects

- **GameNative** and its wrapper: GPL-licensed emulator/application sources used
  to understand delivery and benchmark integration.
- **DXVK**: LGPL-licensed Direct3D-to-Vulkan translation layer used in the game
  benchmarks.
- **ExynosTools**: capability and packaging reference only. It has no declared
  license in the pinned source, so no code is copied from it.

## This continuation

The Xclipse 940-specific investigation, sgpu adaptations, correctness tests,
benchmark harness, telemetry, documentation and measured game results in this
repository are maintained as original work in this continuation. Changes are
kept incremental, attributed in commits where applicable, and validated against
the Samsung driver before being promoted.

See `third_party/MANIFEST.md` for pinned source revisions and license handling.
