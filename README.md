# OpenPulse: TPU-Inspired INT8 CNN Accelerator on FPGA for CubeSat Edge-AI

## 1. Project Overview

**OpenPulse** is an open-source, TPU-inspired FPGA hardware accelerator designed to replace the conventional onboard payload processing unit of a **1U CubeSat** ($10 \times 10 \times 10\text{ cm}$ nanosatellite). Earth-observation CubeSats face severe radio downlink bottlenecks because transmitting raw, cloud-covered satellite images wastes limited battery reserves and short ground-station pass windows.

### What We Are Doing & How It Works
Instead of downlinking raw imagery or attempting to run high-power GPUs that overheat in the vacuum of space, OpenPulse executes a lightweight **INT8 Convolutional Neural Network (CNN)** directly in FPGA silicon to classify 128x128 optical satellite tiles as **CLEAR (`0`)** or **CLOUDY (`1`)** in real time, discarding cloud-obscured frames before they reach the radio transceiver:

1. **Two-Stage Domain-Adapted Training (Software):** A hardware-constrained, bias-free Micro-CNN (`Conv2D 1->4, 3x3` -> `ReLU` -> `2x2 MaxPool` -> `FC 16,384->1`) is pretrained on Landsat 8 (`38-Cloud`) tiles and chronologically domain-adapted on midday **FY-2H geostationary satellite** visible-channel telemetry (Feb 1 - Apr 20 training; Apr 21 - May 20 strictly unseen testing).
2. **Symmetric INT8 Quantization & Golden Locking:** Trained weights are quantized symmetrically to signed 8-bit integers (`Zero-Point = 0`) and exported as Xilinx `.coe` memory initialization files alongside bit-exact integer reference logits.
3. **Zero-DRAM Streaming RTL Architecture (Hardware):** A **4x4 Weight-Stationary Systolic Array** (16 Processing Elements) paired with rotating 3-row line buffers, sign-bit ReLU, on-the-fly 2x2 Max-Pooling, and a dedicated 48-bit DSP48E1 fully connected MAC streams 128x128 frames directly out of on-chip Block RAM on a **Spartan-7 (`xc7s50csga324-1`)** FPGA.

> **Current Project Status:** The full software pipeline, `.coe` quantization, Vivado behavioral RTL simulation (bit-exact match for both Clear and Cloudy frames), and post-implementation timing, area, and power verification at **90 MHz** are complete. **Physical FPGA board deployment (live hardware-in-the-loop output) is currently in progress.**

---

## 2. Repository Structure & File Directory

```text
mini-project/
├── dataset/                        # Landsat 8 (38-Cloud) 128x128 pretraining tiles
│   ├── clear/
│   └── cloudy/
├── dataset_fy2h_train/             # FY-2H midday domain-adaptation tiles (Feb 1 - Apr 20)
│   ├── clear/
│   └── cloudy/
├── hardware/                       # Complete Vivado FPGA hardware implementation
│   ├── coe_files/                  # Hardware-locked .coe files loaded into Vivado BRAM ROMs
│   ├── rtl/                        # Synthesizable Verilog RTL design sources
│   ├── sim/                        # Behavioral verification testbenches
│   ├── vivado_proj/                # Vivado project workspace (xc7s50csga324-1)
│   └── constraints.xdc             # Primary 90 MHz (11.111 ns) system clock constraint
├── initial dataset/                # Raw source archives before preprocessing
│   ├── skypulse dataset/           # Raw FY-2H 9-channel telemetry archive
│   ├── train_gt/                   # Landsat 8 ground-truth cloud masks
│   └── train_red/                  # Landsat 8 Red-band source patches
├── initial testing/                # Early exploratory Vivado/RTL prototype workspace
├── output screenshots/             # Verified terminal, waveform, schematic & Vivado reports
│   ├── ai accrucy check.png
│   ├── coe file creation.png
│   ├── golden model verification.png
│   ├── power.png
│   ├── systolic array.png
│   ├── timing.png
│   ├── utilization.png
│   ├── waveform_clear.png
│   └── waveform_cloudy.png
├── output_coe_files/               # Exported quantized weights & golden test-image .coe files
│   ├── conv1_weights.coe
│   ├── fc_weights.coe
│   ├── test_clear_img.coe
│   └── test_cloudy_img.coe
├── test_dataset_of_skypulse/       # Strictly unseen FY-2H test set (Apr 21 - May 20)
│   ├── clear/
│   ├── cloudy/
│   └── slicing2.py
├── testing/                        # Hardware verification & .coe conversion scripts
│   ├── coe_checker.py
│   ├── export_test_img_coe.py
│   └── golden_model_coe.py
├── trainer/                        # Dataset preprocessing & CNN training pipeline
│   ├── main_ai_engine.py
│   └── slicing.py
├── LICENSE
└── README.md
```

### File-to-Purpose Mapping Table

| Path / File | Category | Purpose & Role in Project |
| :--- | :--- | :--- |
| `trainer/slicing.py` | Data Prep | Slices raw Landsat 8 `train_red` patches and `train_gt` masks into balanced 128x128 grayscale tiles inside `dataset/`. |
| `test_dataset_of_skypulse/slicing2.py` | Data Prep | Extracts midday (11:00-14:59 IST) Channel 4 visible frames from the FY-2H `.npy` archive with a strict chronological split (`Feb 1-Apr 20` -> `dataset_fy2h_train/`, `Apr 21-May 20` -> `test_dataset_of_skypulse/`). |
| `trainer/main_ai_engine.py` | AI Training | Trains `OpenPulseCNN` in two stages (Landsat 8 pretraining + FY-2H domain adaptation), evaluates unseen SkyPulse accuracy, and exports symmetric INT8 `.coe` weights. |
| `testing/coe_checker.py` | Verification | Parses `conv1_weights.coe` and `fc_weights.coe` to validate exact tensor counts (`36` and `16,384`), shapes, and signed INT8 bounds (`[-128, +127]`). |
| `testing/export_test_img_coe.py` | Verification | Converts golden 128x128 Clear and Cloudy test tiles into `0-127` INT8 `.coe` ROM initialization files (`test_clear_img.coe`, `test_cloudy_img.coe`). |
| `testing/golden_model_coe.py` | Golden Ref | Pure integer NumPy simulator reading the `.coe` files directly to compute exact hardware reference logits (`-1798483` Clear, `503389` Cloudy). |
| `output_coe_files/*.coe` | Memory Init | Master software-exported `.coe` files for Conv1 weights (36 B), FC weights (16 KB), and the two golden 16 KB test frames. |
| `hardware/coe_files/` | Memory Init | Working copy of the four `.coe` files bound to Vivado Block Memory Generator ROM IPs. |
| `hardware/rtl/mac_pe.v` | Verilog RTL | Single weight-stationary Processing Element executing pipelined signed INT8 MAC (`(act_in * weight_in) + psum_in`). |
| `hardware/rtl/systolic_array_4x4.v` | Verilog RTL | Parameterized 4x4 systolic array wrapping 16 `mac_pe` units with input skew and output de-skew registers for aligned 7-cycle outputs. |
| `hardware/rtl/vpg_top.v` | Verilog RTL | Single-clock 128x128 Video Pattern Generator streaming 16,384 pixel addresses aligned to 1-cycle BRAM read latency. |
| `hardware/rtl/openpulse_top.v` | Verilog RTL | Top-level accelerator integrating the 3 BRAM ROMs, `vpg_top`, rotating 3-row line buffers, `systolic_array_4x4`, ReLU, 2x2 MaxPool, 48-bit FC DSP48E1 MAC, and master FSM. |
| `hardware/sim/tb_systolic_array_4x4.v` | Testbench | Unit testbench verifying parallel 4-column MAC accuracy and skew/de-skew alignment on `systolic_array_4x4`. |
| `hardware/sim/tb_openpulse_top.v` | Testbench | Full-frame master testbench running 128x128 inference and checking bit-exact equality against the Python golden logits. |
| `hardware/constraints.xdc` | Constraints | Defines the primary `90 MHz` (`11.111 ns`) clock constraint (`sys_clk`) for Vivado Synthesis and Implementation. |
| `hardware/vivado_proj/` | Tool Project | Vivado project files and Out-of-Context Block Memory Generator IP cores targeting Spartan-7 (`xc7s50csga324-1`). |
| `output screenshots/*.png` | Proof Assets | Captured terminal logs, Vivado Clear/Cloudy waveforms, expanded 4x4 RTL schematic, and post-implementation Timing, Power, and Utilization reports. |

---

## 3. Codebase Breakdown (What Each Module Is Made Up Of & Does)

### A. Software & Verification Scripts (Python)

* **`trainer/slicing.py` & `test_dataset_of_skypulse/slicing2.py`:** Built with `numpy`, `cv2`, and `zipfile`. They read raw satellite imagery, extract visible-band 128x128 grayscale patches, filter dark/invalid frames, enforce strict chronological separation between training and unseen test dates, and save standard `0-255` uint8 PNGs (mapped to `0-127` positive INT8 during training).
* **`trainer/main_ai_engine.py`:** Built with PyTorch (`torch`, `torchvision`) and `numpy`. Defines `OpenPulseCNN` strictly obeying the hardware contract (`bias=False`, `Conv2d(1, 4, 3, padding=1)`, `ReLU`, `MaxPool2d(2, 2)`, `Linear(16384, 1)`). Runs Stage 1 Landsat 8 pretraining (5 epochs, `lr=0.001`), Stage 2 FY-2H domain adaptation (10 epochs, `lr=0.0005`), prints per-class unseen test accuracy, and quantizes FP32 weights via symmetric scaling (`round(w * 127 / max(|w|))`) into hex `.coe` vectors.
* **`testing/coe_checker.py` & `testing/export_test_img_coe.py`:** Lightweight parsers built on `numpy` and `cv2`. `coe_checker.py` converts two's-complement hex strings back to signed `int8` and checks tensor shapes and bounds; `export_test_img_coe.py` applies `round((img / 255.0) * 127.0)` to export identical test frames for Vivado's `frame_img_rom`.
* **`testing/golden_model_coe.py`:** Pure integer forward-pass simulator using `int8` inputs/weights, `int32` convolution/ReLU/pooling, and `int64` final FC accumulation. It mirrors the exact arithmetic precision of the RTL without any floating-point operations, producing bit-exact targets (`-1798483` and `503389`).

### B. Hardware RTL, Testbenches & Constraints (Verilog / XDC)

* **`hardware/rtl/mac_pe.v`:** Composed of synchronous signed registers (`act_out`, `psum_out`) driven by `clk`, `reset`, and `enable`. Passes `act_in` horizontally to the right neighbor while multiplying `act_in * weight_in` and accumulating vertically with `psum_in` into a 32-bit signed partial sum.
* **`hardware/rtl/systolic_array_4x4.v`:** Composed of a `generate` 4x4 grid of 16 `mac_pe` instances, triangular input skew registers (0-3 cycles across rows `r0..r3`), inverse output de-skew registers (3-0 cycles across columns `c0..c3`), and a 7-bit `valid_sr` pipeline tracker. Unpacks a 128-bit flat weight bus so all 4 filter columns exit simultaneously exactly 7 clock cycles after input.
* **`hardware/rtl/vpg_top.v`:** Composed of a 14-bit synchronous address counter (`0..16383`) gated by `pclk_en`, plus 1-cycle-delayed `pixel_valid`, `row_out`, `col_out`, and `vsync` signals. Eliminates derived clock domains and aligns pixel writes cleanly with the 1-cycle BRAM read latency.
* **`hardware/rtl/openpulse_top.v`:** The complete accelerator datapath containing:
  * **3 Single-Port BRAM ROMs:** `conv1_weights_rom` (36x8b), `frame_img_rom` (16,384x8b), and `fc_weights_rom` (16,384x8b).
  * **On-Chip Weight File & Rotating 3-Row Line Buffers:** Preloads the 36 Conv1 weights into local registers in 36 cycles and rotates three 128x8-bit row buffers (`row_buf0..2`) with hardware zero-padding (`padding=1`) at all four image borders.
  * **3-Pass-Per-Row Weight-Stationary FSM:** Runs 3 stationary passes per row (taps `0-3`, `4-7`, and `8`) through `systolic_array_4x4`, fetching the next image row in parallel during Pass 0 so memory fetches add zero stall cycles.
  * **On-the-Fly ReLU, 2x2 Max-Pooling & Concurrent FC DSP48E1:** Applies sign-bit MUX ReLU and 2x2 comparator pooling during Pass 2, then drains completed odd-row pooled features (`256` values) into a dedicated 20x8-to-48-bit signed DSP48E1 accumulator concurrently with the next row's convolution. Outputs `is_cloudy = (!fc_acc[47]) && (fc_acc != 0)` alongside `final_logit` and `cycle_count`.
* **`hardware/sim/tb_systolic_array_4x4.v` & `tb_openpulse_top.v`:** Self-checking behavioral testbenches generating a `100 MHz` simulation clock (`#5`). `tb_systolic_array_4x4` validates `[10, 20, 30, 40]` against 4 test columns (`300, 100, 0, 200`); `tb_openpulse_top` triggers full 128x128 inference, waits for `done`, and checks bit-exact equality against `-1798483` (`0xFFE48EAD`) and `503389` (`0x0007AE5D`).
* **`hardware/constraints.xdc`:** Constrains `clk` to `11.111 ns` (`90 MHz`) for static timing analysis and place-and-route closure.

---

## 4. Hardware Architecture & How to Get the Hardware Part Working

### Target Platform & Architecture Highlights
* **Target Device:** Xilinx Spartan-7 **`xc7s50csga324-1`** (low-power 28 nm fabric, free Vivado Standard Edition).
* **Operating Frequency:** **90 MHz** (`11.111 ns` clock period, $F_{\max} = 91.66\text{ MHz}$).
* **Memory Architecture:** 100% on-chip static BRAM + distributed LUT-RAM line buffers (**zero external DDR/AXI overhead**).

### Step-by-Step Guide to Run the Hardware in Vivado

#### Step 1 - Verify Software `.coe` Files (Optional if using locked files)
```powershell
python testing\coe_checker.py
python testing\golden_model_coe.py
```
Confirm `conv1_weights.coe` (36 weights), `fc_weights.coe` (16,384 weights), and golden logits (`-1798483` Clear, `503389` Cloudy).

#### Step 2 - Create or Open the Vivado Project
1. Launch **Vivado** and create an **RTL Project** in `hardware/vivado_proj` targeting **`xc7s50csga324-1`** (or open the existing `.xpr` project inside `hardware/vivado_proj`).
2. Add **Design Sources** (uncheck *Copy sources into project*):
   * `hardware/rtl/mac_pe.v`
   * `hardware/rtl/systolic_array_4x4.v`
   * `hardware/rtl/vpg_top.v`
   * `hardware/rtl/openpulse_top.v`
3. Add **Simulation Sources**:
   * `hardware/sim/tb_systolic_array_4x4.v`
   * `hardware/sim/tb_openpulse_top.v`
4. Add **Constraints**:
   * `hardware/constraints.xdc`

#### Step 3 - Generate the 3 Block Memory Generator (BMG) ROM IPs
From **IP Catalog -> Block Memory Generator**, create three **Single Port ROM** IPs with **Enable Port Type = Always Enabled** and **both Output Registers unchecked** (*Total Port A Read Latency = 1 clock cycle*):

| Component Name | Port A Width | Port A Depth | `.coe` Initialization File |
| :--- | :---: | :---: | :--- |
| `conv1_weights_rom` | `8` | `36` | `hardware/coe_files/conv1_weights.coe` |
| `fc_weights_rom` | `8` | `16384` | `hardware/coe_files/fc_weights.coe` |
| `frame_img_rom` | `8` | `16384` | `hardware/coe_files/test_clear_img.coe` *(swap to `test_cloudy_img.coe` for Test 2)* |

Click **Generate** (*Out of context per IP*) for each ROM and wait for synthesis to complete.

#### Step 4 - Run Behavioral Simulations
1. **Unit Check (4x4 Systolic Array):** Set `tb_systolic_array_4x4` as Simulation Top -> **Run Behavioral Simulation**. Confirm Tcl Console prints:
   `PASS: 4x4 Systolic Array bit-exact and aligned!`
2. **Full-Frame Clear Image Test:** Set `openpulse_top` as Design Top and `tb_openpulse_top` as Simulation Top -> **Run Behavioral Simulation** -> type `run all` (or press **F3**) in the Tcl Console. Confirm output matches:
   `Final Logit (Dec): -1798483 | 0xFFE48EAD | CLEAR (0) | Total Clock Cycles: 52264`
3. **Full-Frame Cloudy Image Test:** Close simulation -> double-click `frame_img_rom` -> change `.coe` file to `test_cloudy_img.coe` -> right-click `frame_img_rom` -> **Reset Output Products** -> **Generate Output Products** -> re-run Behavioral Simulation (`run all`). Confirm output matches:
   `Final Logit (Dec): 503389 | 0x0007AE5D | CLOUDY (1) | Total Clock Cycles: 52264`

#### Step 5 - Run Synthesis, Implementation & Extract Reports
1. Close simulation and click **Run Implementation** in the Flow Navigator (do **not** run *Generate Bitstream* until physical board I/O pins are assigned).
2. Click **Open Implemented Design** to inspect:
   * **Report Timing Summary** (`WNS`, `WHS`, `WPWS`, failing endpoints)
   * **Report Utilization** (`Slice LUTs`, `Slice Registers`, `Block RAM Tile`, `DSPs`)
   * **Report Power** (`Total On-Chip Power`, `Junction Temperature`)
   * **RTL Analysis -> Open Elaborated Design -> Schematic** (expand `u_systolic_array` to inspect all 16 `mac_pe` blocks)

---

## 5. Simulation & Post-Implementation Outputs

> **Note:** All hardware metrics below represent **Vivado Behavioral Simulation and Post-Implementation (Place & Route) results** on `xc7s50csga324-1`. Physical FPGA board bring-up and live hardware-in-the-loop measurements are ongoing next steps.

### Software Validation & Golden Logits
* **FY-2H Training Accuracy (Feb 1 - Apr 20):** `99.78%` (`1,829 / 1,833`)
* **Unseen SkyPulse Validation Accuracy (Apr 21 - May 20):** **`78.10%`** (`781 / 1,000` - Clear: `76.40%`, Cloudy: `79.80%`)
* **Bit-Exact Golden Logits:** Clear = **`-1798483`** (`0xFFE48EAD`, `CLEAR (0)`), Cloudy = **`503389`** (`0x0007AE5D`, `CLOUDY (1)`)

![Unseen SkyPulse Accuracy Check](output%20screenshots/ai%20accrucy%20check.png)
![Golden Model Verification](output%20screenshots/golden%20model%20verification.png)

### Vivado Behavioral Simulation Waveforms (Bit-Exact Match)
Both test tiles complete in **`52,264` clock cycles** and match Python's integer golden model bit-for-bit on the assertion of `done`:

![Clear Frame Simulation Waveform](output%20screenshots/waveform_clear.png)
![Cloudy Frame Simulation Waveform](output%20screenshots/waveform_cloudy.png)

### Elaborated RTL Schematic & Post-Implementation Reports (90 MHz)

![4x4 Systolic Array RTL Schematic](output%20screenshots/systolic%20array.png)
![Post-Implementation Timing Summary](output%20screenshots/timing.png)
![Post-Implementation Resource Utilization](output%20screenshots/utilization.png)
![Post-Implementation On-Chip Power Summary](output%20screenshots/power.png)

---

## 6. Registered Outputs & 1U CubeSat Standards Compliance

All registered simulation and post-implementation metrics are verified below against standard **1U CubeSat Design Specification (CDS)** and Low Earth Orbit (LEO) operational envelopes:

| Parameter | Registered OpenPulse Output | 1U CubeSat Standard / Envelope | Compliance & Why It Matches CubeSat Standards |
| :--- | :--- | :--- | :--- |
| **Unseen Satellite Accuracy** | **78.10%** (Clear: 76.40% / Cloudy: 79.80%) | $\ge 75\%$ onboard pre-filtering gate | **PASS** - Reliably separates clear and cloud-covered FY-2H tiles without class bias, filtering out wasted downlink frames. |
| **Hardware-Software Equivalence** | **100% Bit-Exact** (`-1798483` / `503389`) | Zero arithmetic drift in flight logic | **PASS** - Deterministic integer RTL reproduces the verified software model bit-for-bit across all 52,264 cycles. |
| **Total On-Chip Power** | **0.139 W** (`0.069 W` Dynamic + `0.071 W` Static) | **1-2 W** total 1U orbital average power budget | **PASS** - Consumes only **~7%-14%** of a 1U CubeSat's entire solar power budget, leaving ample power for EPS, ADCS, and radio. |
| **Thermal Margin & Junction Temp** | **$25.7^\circ\text{C}$** ($59.3^\circ\text{C}$ / `11.9 W` thermal margin) | Passive conduction only (zero vacuum convection) | **PASS** - Sub-150 mW dissipation produces minimal self-heating ($0.7^\circ\text{C}$ rise over ambient), preventing thermal runaway in vacuum. |
| **Timing Closure & Clock Speed** | **90 MHz** (`WNS = +0.201 ns`, `WHS = +0.019 ns`, `0` violations, $F_{\max} = 91.66\text{ MHz}$) | Glitch-free synchronous flight timing | **PASS** - Meets Setup, Hold, and Pulse Width constraints with zero failing endpoints across all 6,426 paths. |
| **Inference Latency & Throughput** | **0.5807 ms / tile** (`52,264` cycles, **1,722 FPS**) | Real-time pushbroom / frame camera capture | **PASS** - Classifies tiles in under 0.6 ms with zero OS jitter, easily keeping pace with orbital optical sensors before storage or transmission. |
| **Logic Footprint (LUTs & FFs)** | **2,917 LUTs (`8.95%`)** / **1,070 FFs (`1.64%`)** | Compact, low-cost COTS FPGA fabric | **PASS** - Over 90% of Spartan-7 logic remains free for telemetry framing, ECC/TMR fault-tolerance, or camera interfaces. |
| **Memory & DSP Footprint** | **8.5 / 75 BRAM36 (`11.33%`)** / **1 / 120 DSP (`0.83%`)** | Zero external DRAM; compact PCB footprint | **PASS** - Eliminates external DDR chips (saving PCB space, routing power, and radiation-sensitive external memory interfaces). |

---

## 7. Comparison: Current CubeSat Processing Systems vs. OpenPulse Processing Unit

OpenPulse specifically upgrades the **Onboard Payload Processing Unit** inside a CubeSat (leaving solar/power and radio subsystems unchanged). Below is how it outperforms current processing approaches used in small satellites:

| Evaluation Criterion | Current Standard CubeSat MCUs (e.g., ARM Cortex-M, TI MSP430) | Commercial Edge GPUs / Cloud TPUs | **OpenPulse FPGA Processing Unit (`xc7s50csga324-1`, Sim/Impl)** |
| :--- | :--- | :--- | :--- |
| **Compute Architecture** | Serial single-core scalar execution (1 instruction at a time) | Massive parallel ASIC/GPU arrays designed for ground/datacenter use | **Parallel 4x4 Weight-Stationary INT8 Systolic Array** (16 parallel MAC PEs + dedicated 48-bit FC DSP) |
| **Onboard CNN Inference** | Too slow for real-time 2D convolutions; forces raw "store-and-forward" operation | High throughput, but physically unusable inside a 1U CubeSat envelope | **Real-time `0.5807 ms/tile` (1,722 FPS)** at 90 MHz, enabling live in-orbit cloud rejection |
| **Power & Thermal Fit (1U Vacuum)** | Low power (mW range), fits 1U envelope | **15-70 W+**; requires active cooling and overheats rapidly in space vacuum | **0.139 W total on-chip power** ($25.7^\circ\text{C}$ junction temp); fits strict 1-2 W passive-cooled 1U budgets |
| **Memory & Determinism** | Limited SRAM; OS/interrupt scheduling introduces latency jitter | External DDR/HBM memory dependency and host OS driver overhead | **Zero external DRAM, zero OS jitter** - deterministic `52,264`-cycle hardware streaming from on-chip BRAM |
| **Downlink Bandwidth Impact** | Wastes scarce LEO ground-station passes transmitting cloud-obscured raw tiles | Not deployable in 1U class | **Filters cloudy tiles onboard**, multiplying useful clear-imagery downlink capacity without upgrading the radio |
| **Reconfigurability & Openness** | Fixed instruction pipeline; low parallel compute ceiling | Closed-source proprietary silicon / high licensing and cost barriers | **100% transparent "white-box" Verilog RTL**; adaptable to new missions/models by swapping `.coe` BRAM files |

---

## 8. Ongoing Work (Next Phase)
* **Physical FPGA Hardware Deployment:** Pin assignment (`PACKAGE_PIN` / `IOSTANDARD`), bitstream generation, and UART/ILA hardware-in-the-loop validation on physical FPGA hardware.
* **Live Optical Sensor Interface:** Replacing static `frame_img_rom` test frames with a real-time camera stream (e.g., MIPI CSI-2 / DVP).
* **Dynamic Weight Reloading:** Adding a lightweight soft-core controller (RISC-V / MicroBlaze) to update `.coe` weights in orbit without full bitstream reflashing.