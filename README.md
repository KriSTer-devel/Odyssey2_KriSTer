# Magnavox Odyssey 2 / Videopac for KriSTer (AMD Kria KV260)

KV260 port of **Magnavox Odyssey 2 / Videopac** (`odyssey2`) built on the [`KriSTer-devel`](https://github.com/KriSTer-devel) FPGA framework.

## Verification Status

- **Category:** Console
- **Status:** **PORTED + XSIM ELAB + VERILATOR SV-LINT PASS (pending morning Vivado .bit.bin & KV260 HDMI test)**
- **Port Notes:** Fixed 42.95MHz MMCM PLL (-0.013%) & ADC_BUS inout.
- **Live HDMI Test:** Pending morning KV260 hardware validation with real game ROMs *(no ROMs or BIOS files are included in this repository)*

## Upstream Attribution

- **Upstream MiSTer Core:** [https://github.com/MiSTer-devel/Odyssey2_MiSTer](https://github.com/MiSTer-devel/Odyssey2_MiSTer)
- **Upstream Commit:** `3ea6a6119e7d`

## Repository Layout

- `rtl/` — KV260-ported HDL sources (`pll.sv`, `emu_patched.sv`, `kv260_core_emu_adapter.sv`, and Vivado-patched upstream RTL)
- `kv260/` — Portable Vivado 2024.1 build Tcl (`build_odyssey2_kv260.tcl`), drop-in core manifest (`odyssey2.kvcore`), and `manifest.json`

## Building

```bash
git clone https://github.com/KriSTer-devel/Template_KriSTer.git
git clone https://github.com/KriSTer-devel/Odyssey2_KriSTer.git
git clone https://github.com/MiSTer-devel/Odyssey2_MiSTer.git Odyssey2_KriSTer/upstream && git -C Odyssey2_KriSTer/upstream checkout 3ea6a6119e7d
export KRISTER_TEMPLATE_DIR="$(pwd)/Template_KriSTer"
export UPSTREAM_CORE_DIR="$(pwd)/Odyssey2_KriSTer/upstream"
vivado -mode batch -stack 2000 -source Odyssey2_KriSTer/kv260/build_odyssey2_kv260.tcl -tclargs --jobs 4
```

## License & Media Policy

This repository contains **source code only**. Zero copyrighted ROMs, BIOSes, bitstreams, or screenshots are distributed here.
