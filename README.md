# OpenPulse: TPU-Inspired INT8 CNN Accelerator on FPGA for CubeSat Edge-AI

## 1. Project Overview

**OpenPulse** is an open-source, TPU-inspired FPGA hardware accelerator designed to upgrade the onboard payload processing unit of a **1U CubeSat** ($10 \times 10 \times 10\text{ cm}$). Because Earth-observation CubeSats face tight battery budgets and short ground-station pass windows, transmitting cloud-obscured satellite images wastes scarce downlink bandwidth.

OpenPulse executes a lightweight, zero-DRAM **INT8 Convolutional Neural Network (`OpenPulseCNN`)** directly in FPGA silicon to classify $128 \times 128$ satellite tiles as **CLEAR (`0`)** or **CLOUDY (`1`)** in real time before transmission:

1. **Two-Stage Domain-Adapted Training:** Pretrained on Landsat 8 (`38-Cloud`) tiles and chronologically domain-adapted on midday **FY-2H** visible-channel telemetry (Feb 1 – Apr 20 training; Apr 21 – May 20 strictly unseen testing).
2. **Symmetric INT8 Quantization:** Weights are quantized to signed 8-bit integers (`Zero-Point = 0`) and exported as Xilinx `.coe` files alongside bit-exact integer reference logits.
3. **Zero-DRAM Streaming RTL:** A $4 \times 4$ **Weight-Stationary Systolic Array** (16 PEs), rotating 3-row line buffers, sign-bit ReLU, on-the-fly $2 \times 2$ Max-Pooling, and a dedicated 48-bit DSP48E1 FC MAC stream frames directly from on-chip BRAM on **Spartan-7 (`xc7s50csga324-1`)** at **90 MHz** ($0.139\text{ W}$).
4. **Live 20-Tile Physical FPGA Deployment:** Extended with an external BRAM frame buffer and deployed on a physical **Digilent Nexys A7-100T (`xc7a100tcsg324-1`)** over USB-UART (`115200` baud) — see **Section 12**.

> **Current Project Status:** The software pipeline, `.coe` quantization, Spartan-7 post-implementation verification (`90 MHz`, `0.139 W`), 20-tile behavioral simulation, and **live 20-tile physical FPGA execution on the Digilent Nexys A7-100T** are complete.

---

## 2. Why CubeSat? (Target Application)

A **1U CubeSat** ($10 \times 10 \times 10\text{ cm}$, $\approx 1.33\text{ kg}$) in Low Earth Orbit operates under three hard constraints that rule out conventional edge GPUs:

- **Strict Power Budget ($1\text{–}2\text{ W}$):** Body-mounted 1U solar panels strictly cap payload compute wattage.
- **Zero Convection Cooling:** Heat in vacuum escapes only via conduction/radiation; commercial GPUs ($15\text{–}70\text{ W}+$) rapidly overheat.
- **Downlink Bottleneck:** Short ground passes and low radio bandwidth make transmitting cloudy frames prohibitively expensive.

OpenPulse upgrades only the **Onboard Payload Processing Unit**, filtering cloudy frames in orbit before they reach the radio transceiver.

### Sample Satellite Imagery (Training & Unseen Validation)

| Clear Tile (Landsat 8 Golden Ref) | Cloudy Tile (Landsat 8 Golden Ref) | Unseen SkyPulse Clear (FY-2H) | Unseen SkyPulse Cloudy (FY-2H) |
| :---: | :---: | :---: | :---: |
| ![Landsat 8 Clear Tile](dataset/clear/tile_0000.png) | ![Landsat 8 Cloudy Tile](dataset/cloudy/tile_0000.png) | ![SkyPulse FY-2H Clear Tile](test_dataset_of_skypulse/clear/fy2h_test_clear_0000.png) | ![SkyPulse FY-2H Cloudy Tile](test_dataset_of_skypulse/cloudy/fy2h_test_cloudy_0000.png) |
| `dataset/clear/tile_0000.png` | `dataset/cloudy/tile_0000.png` | `fy2h_test_clear_0000.png` | `fy2h_test_cloudy_0000.png` |

---

## 3. AI Model (`OpenPulseCNN`)

`OpenPulseCNN` is a shallow, bias-free, BatchNorm-free **Micro-CNN** (`16,420` total INT8 parameters $\approx 16.04\text{ KB}$) built for binary cloud classification (**CLEAR `0`** vs. **CLOUDY `1`**) on $128 \times 128$ grayscale tiles:

1. **`Conv1` (`1 -> 4`, $3 \times 3$, `pad = 1`, `36` weights):** Extracts cloud edges, brightness, and texture across 4 filters.
2. **`ReLU`:** Zeroes negative activations via a single sign-bit multiplexer.
3. **`2x2 MaxPool` (`stride = 2`):** Downsamples $128 \times 128 \to 64 \times 64$ on the fly, cutting downstream FC weights by $4\times$.
4. **`FC` (`16,384 -> 1`):** Computes a single signed 48-bit integer logit (`logit > 0` $\to$ **CLOUDY**, `logit <= 0` $\to$ **CLEAR**).

Trained in FP32 via two-stage transfer learning (Landsat 8 [1], [2] $\to$ FY-2H midday frames) and post-training quantized symmetrically to INT8 (`[-128, +127]`), the entire model fits inside on-chip FPGA Block RAM with zero external DRAM.

---

## 4. Repository Structure & Hardware Co-Design

```text
mini-project/
├── dataset/                        # Landsat 8 (38-Cloud) 128x128 pretraining tiles
├── dataset_fy2h_train/             # FY-2H midday domain-adaptation tiles (Feb 1 - Apr 20)
├── test_dataset_of_skypulse/       # Strictly unseen FY-2H test set (Apr 21 - May 20) + slicing2.py
├── trainer/                        # slicing.py, main_ai_engine.py
├── testing/                        # coe_checker.py, export_test_img_coe.py, golden_model_coe.py
├── output_coe_files/               # Exported conv1, fc, test_clear, and test_cloudy .coe files
├── hardware/                       # Spartan-7 Vivado project, RTL (mac_pe, systolic_array_4x4, vpg_top, openpulse_top), sim, constraints.xdc
├── fpga-implementation/            # Nexys A7-100T live 20-tile deployment (nexys_a7_vis_top.v, openpulse_top.v, xdc, tiles_20x16384.hex, UART scripts)
└── output screenshots/             # Waveforms, schematics, accuracy, Vivado & live FPGA UART reports
```

### AI-to-Hardware Co-Design Requirements

| AI Specification | FPGA Implementation | Design Purpose |
| :--- | :--- | :--- |
| **Input:** $128 \times 128$ grayscale (`16,384` B) | `frame_img_rom` / `uart_frame_ram` + 3-row line buffers ($3 \times 128$ B) | Zero external DDR; minimal on-chip buffer footprint |
| **Precision:** Symmetric INT8 (`ZP = 0`), no Bias/BN | Pure signed integer MAC (`(act * w) + psum`) | Eliminates FPU, dividers, and zero-point offset logic |
| **`Conv1` (`1->4`, $3 \times 3$):** `36` weights | $4 \times 4$ Weight-Stationary Systolic Array (3 passes/row) | Maps 1 column per filter; weights held in local FFs |
| **`ReLU` + `2x2 MaxPool`** | Sign-bit MUX + on-the-fly Pass-2 comparators | Avoids storing full $128 \times 128 \times 4$ feature maps |
| **`FC` (`16,384 -> 1`), 48-bit acc** | Concurrent DSP48E1 MAC + `fc_weights_rom` (4 BRAM36) | Streams 256 pooled features per odd row with zero stalls |
| **Decision Gate (`logit > 0`)** | `is_cloudy = (!fc_acc[47]) && (fc_acc != 48'sd0)` | Single-cycle flight flag; `16,420` params fit in `8.5` BRAM36 |

---

## 5. End-to-End System Architecture Flowchart

```mermaid
flowchart TD
    subgraph SW["Phase 1: Software Training, Quantization & Golden Verification (Python)"]
        A1["Raw Satellite Datasets<br/>Landsat 8 (38-Cloud) + FY-2H SkyPulse (Ch 4 Vis)"] --> A2["Tile Extraction & Chronological Split<br/>slicing.py & slicing2.py (128x128 Grayscale)"]
        A2 --> A3["Two-Stage PyTorch Training (main_ai_engine.py)<br/>Stage 1: Landsat 8 Pretrain -> Stage 2: FY-2H Feb-Apr 20"]
        A3 --> A4["Unseen SkyPulse Validation (Apr 21 - May 20)<br/>78.10% Accuracy (Clear: 76.40% | Cloudy: 79.80%)"]
        A3 --> A5["Symmetric INT8 Quantization (Zero-Point = 0)<br/>Export conv1_weights.coe (36B) & fc_weights.coe (16KB)"]
        A5 --> A6["Automated Software Checks<br/>coe_checker.py + golden_model_coe.py<br/>Locked Logits: -1798483 (Clear) / 503389 (Cloudy)"]
    end

    subgraph HW["Phase 2: On-Chip FPGA Streaming Architecture (openpulse_top.v @ 90 MHz)"]
        B1["frame_img_rom / uart_frame_ram<br/>16,384 x 8-bit BRAM"] --> B2["vpg_top.v<br/>128x128 Pixel Streamer<br/>(1-Cycle BRAM Aligned)"]
        B2 --> B3["Rotating 3-Row Line Buffers<br/>3 x 128 x 8-bit + Border Zero-Padding (pad=1)"]
        C1["conv1_weights_rom<br/>36 x 8-bit BRAM"] --> C2["Local Weight File<br/>(4 Filters x 9 Taps)"]
        B3 --> B4["systolic_array_4x4.v<br/>16 x mac_pe (Weight-Stationary 3-Pass/Row)<br/>Skew/De-Skew Aligned (7-Cycle Latency)"]
        C2 --> B4
        B4 --> B5["Row Partial Sum Accumulator<br/>+ Sign-Bit MUX ReLU<br/>+ On-the-Fly 2x2 Max-Pooling"]
        B5 --> B6["Concurrent Dedicated FC DSP48E1 MAC<br/>20-bit Act x 8-bit Weight -> 48-bit Signed Acc"]
        D1["fc_weights_rom<br/>16,384 x 8-bit BRAM"] --> B6
        B6 --> B7["Final Sign-Bit Decision Comparator<br/>final_logit[31:0] | is_cloudy (0=CLEAR / 1=CLOUDY)<br/>Total Latency: 52,264 Cycles (0.5807 ms)"]
    end

    A5 -.->|"Initialize Vivado BMG ROMs"| C1
    A5 -.->|"Initialize Vivado BMG ROMs"| D1
    A6 -.->|"Bit-Exact Testbench Check"| B7
```

---

## 6. Software Pipeline (Ordered Execution)

### Prerequisites
```powershell
pip install torch torchvision numpy opencv-python pyserial
```

Run the Python scripts from the `mini-project/` root in this exact order:

| Order | Command | Purpose & Expected Output |
| :---: | :--- | :--- |
| **1** | `python trainer\slicing.py` | Slices Landsat 8 `train_red` + `train_gt` into balanced $128 \times 128$ tiles in `dataset/`. |
| **2** | `python test_dataset_of_skypulse\slicing2.py` | Extracts midday FY-2H Channel 4 tiles (`Feb 1–Apr 20` $\to$ `dataset_fy2h_train/`, `Apr 21–May 20` $\to$ `test_dataset_of_skypulse/`). |
| **3** | `python trainer\main_ai_engine.py` | Trains Stage 1 + Stage 2, validates unseen accuracy (**`78.10%`**; Clear `76.40%`, Cloudy `79.80%`), and exports `conv1_weights.coe` & `fc_weights.coe`. |
| **4** | `python testing\coe_checker.py` | Verifies `.coe` counts (`36` Conv1, `16,384` FC) and signed INT8 bounds (`[-128, +127]`). |
| **5** | `python testing\export_test_img_coe.py` | Exports golden Clear and Cloudy $128 \times 128$ test frames (`0–127`) as `.coe` files. |
| **6** | `python testing\golden_model_coe.py` | Pure-integer NumPy forward pass locking reference logits: Clear = **`-1798483`** (`0`), Cloudy = **`503389`** (`1`). |
| **7** | `python fpga-implementation\shared\run_20_tiles_hex.py COM4` | Streams all 20 raw tiles from `tiles_20x16384.hex` to the programmed Nexys A7 over UART (see **Section 12**). |

---

## 7. Hardware Setup (Spartan-7 Baseline in Vivado)

- **Flight Baseline Device:** Xilinx Spartan-7 **`xc7s50csga324-1`** @ **90 MHz** (`11.111 ns`, $F_{\max} = 91.66\text{ MHz}$).

1. **Create/Open Project:** Open `hardware/vivado_proj` targeting `xc7s50csga324-1`. Add RTL (`mac_pe.v`, `systolic_array_4x4.v`, `vpg_top.v`, `openpulse_top.v`), testbenches (`tb_systolic_array_4x4.v`, `tb_openpulse_top.v`), and `hardware/constraints.xdc`.
2. **Generate 3 Block Memory Generator ROM IPs:** Single Port ROM, **1-cycle read latency** (Output Registers unchecked):
   - `conv1_weights_rom`: Width `8`, Depth `36` (`conv1_weights.coe`)
   - `fc_weights_rom`: Width `8`, Depth `16384` (`fc_weights.coe`)
   - `frame_img_rom`: Width `8`, Depth `16384` (`test_clear_img.coe` or `test_cloudy_img.coe`)
3. **Run Behavioral Simulations:**
   - `tb_systolic_array_4x4` $\to$ `PASS: 4x4 Systolic Array bit-exact and aligned!`
   - `tb_openpulse_top` (`run all`) $\to$ Clear: `-1798483` (`0xFFE48EAD`), Cloudy: `503389` (`0x0007AE5D`), `52,264` cycles.
4. **Run Implementation:** Execute **Run Implementation** and inspect Timing (`WNS`), Utilization, Power, and the elaborated `u_systolic_array` schematic.

---

## 8. Automated Test Cases & Verification Suite

| ID | Module / Script | Automated Check | Status |
| :---: | :--- | :--- | :---: |
| **TC-01** | `trainer/main_ai_engine.py` | 1,000 strictly held-out chronological FY-2H tiles (500 Clear, 500 Cloudy) | **PASS (`78.10%`)** |
| **TC-02** | `testing/coe_checker.py` | Validates `.coe` counts (`36` Conv1, `16,384` FC) and `[-128, +127]` bounds | **PASS** |
| **TC-03** | `testing/golden_model_coe.py` | Pure-integer Conv2D $\to$ ReLU $\to$ MaxPool $\to$ FC forward pass | **PASS** |
| **TC-04** | `sim/tb_systolic_array_4x4.v` | 4-column parallel MAC accuracy & 7-cycle skew/de-skew alignment | **PASS** |
| **TC-05** | `sim/tb_openpulse_top.v` (Clear) | Bit-exact `final_logit === -1798483`, `is_cloudy === 0`, `52,264` cycles | **PASS** |
| **TC-06** | `sim/tb_openpulse_top.v` (Cloudy) | Bit-exact `final_logit === 503389`, `is_cloudy === 1`, `52,264` cycles | **PASS** |
| **TC-07** | `constraints.xdc` @ 90 MHz | Post-route STA, utilization, and power on `xc7s50csga324-1` | **PASS (`0.139 W`)** |

---

## 9. Simulation & Post-Implementation Outputs

### Software Validation, `.coe` Export & Golden Logits
![Unseen SkyPulse Accuracy Check](output%20screenshots/ai%20accrucy%20check.png)
![COE File Creation & Integrity Check](output%20screenshots/coe%20file%20creation.png)
![Golden Model Verification](output%20screenshots/golden%20model%20verification.png)

### Vivado Behavioral Simulation Waveforms (`52,264` Cycles, Bit-Exact)
![Clear Frame Simulation Waveform](output%20screenshots/waveform_clear.png)
![Cloudy Frame Simulation Waveform](output%20screenshots/waveform_cloudy.png)

### Elaborated RTL Schematic & Post-Implementation Reports (`xc7s50csga324-1` @ 90 MHz)
![4x4 Systolic Array RTL Schematic](output%20screenshots/systolic%20array.png)
![Post-Implementation Timing Summary](output%20screenshots/timing.png)
![Post-Implementation Resource Utilization](output%20screenshots/utilization.png)
![Post-Implementation On-Chip Power Summary](output%20screenshots/power.png)

---

## 10. 1U CubeSat Standards Compliance (`xc7s50csga324-1` @ 90 MHz)

| Parameter | Registered OpenPulse Output | 1U CubeSat Envelope | Status |
| :--- | :--- | :--- | :---: |
| **Unseen Satellite Accuracy** | **78.10%** (Clear: 76.40% / Cloudy: 79.80%) | $\ge 75\%$ onboard pre-filtering gate | **PASS** |
| **HW-SW Equivalence** | **100% Bit-Exact** (`-1798483` / `503389`) | Zero arithmetic drift | **PASS** |
| **Total On-Chip Power** | **$0.139\text{ W}$** ($0.069\text{ W}$ Dyn + $0.071\text{ W}$ Stat) | $1\text{–}2\text{ W}$ orbital budget ($\approx 7\%\text{–}14\%$ used) | **PASS** |
| **Thermal Margin** | $25.7^\circ\text{C}$ ($59.3^\circ\text{C}$ / $11.9\text{ W}$ margin) | Passive conduction only | **PASS** |
| **Timing Closure** | `90 MHz` (`WNS = +0.201 ns`, `WHS = +0.019 ns`, `0` violations) | Glitch-free synchronous timing | **PASS** |
| **Latency / Throughput** | **$0.5807\text{ ms / tile}$** (`52,264` cycles, **1,722 FPS**) | Real-time camera stream | **PASS** |
| **Fabric & Memory Footprint** | **2,917 LUTs (`8.95%`)**, **1,070 FFs (`1.64%`)**, **8.5 BRAM36 (`11.33%`)**, **1 DSP (`0.83%`)** | Zero external DRAM | **PASS** |

---

## 11. Comparative Validation & Performance Benchmarks

### A. Mission Downlink Savings (1,000 Unseen FY-2H Tiles)
| Metric | Baseline 1U (No AI) | **OpenPulse Pre-Filter** | Improvement |
| :--- | :---: | :---: | :--- |
| **Tiles Transmitted** | `1,000` | **`483`** (`382` clear + `101` missed clouds) | **`51.7%` bandwidth & radio energy saved** |
| **Cloudy Tiles Blocked** | `0 / 500` (`0%`) | **`399 / 500` (`79.8%`)** | Blocks nearly 4 in 5 wasted cloud frames |
| **Clear-Image Purity** | `50.0%` | **`79.1%`** | **`+29.1%` ($1.58\times$) higher useful downlink** |

### B. Published CubeSat Edge-AI Accelerators
| System / Reference | Platform | Power | Latency | Energy / Tile | 1U Fit ($1\text{–}2\text{ W}$) |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **CloudScout** [3] | Myriad 2 VPU | `1.8 W` | `325.0 ms` | `585.0 mJ` | Marginal (built for 6U; 121 MB RAM) |
| **CloudScout FPGA** [4] | Zynq UltraScale+ (ZU7EV) | `3.4 W` | `141.68 ms` | `481.7 mJ` | Too high ($24.5\times$ OpenPulse power) |
| **CloudSatNet-1** [5] | Zynq-7020 (FINN) | `2.5 W` | `66.7 ms` | `166.7 mJ` | Too high ($18.0\times$ OpenPulse power) |
| **STM32N6 TinyML** [7] | Cortex-M55 + NPU | — | `3.22–30.38 ms` | `0.68–6.45 mJ` | $8.4\times\text{–}80\times$ more energy/tile |
| **OpenPulse (Ours)** | **Spartan-7 (`xc7s50`)** | **`0.139 W`** | **`0.5807 ms`** | **`0.0807 mJ`** | **Fits 1U cleanly, zero DRAM** |

### C. Same-Clock Architectural Speedup (`606,208` MACs @ 90 MHz)
| Architecture | Cycles / Tile | Latency | Throughput | Speedup |
| :--- | :---: | :---: | :---: | :---: |
| **Ideal Serial 1-MAC** | `606,208` | `6.7356 ms` | `148.5 FPS` | `1.00x` |
| **OpenPulse $4 \times 4$ Systolic + FC DSP** | **`52,264`** | **`0.5807 ms`** | **`1,722.0 FPS`** | **`11.60x`** |

---

## 12. 20-Tile Physical FPGA Implementation (Digilent Nexys A7-100T)

To validate OpenPulse on physical silicon beyond static single-tile simulation, the accelerator was ported to a **Digilent Nexys A7-100T (`xc7a100tcsg324-1`)** with live 20-tile USB-UART streaming (`COM4 @ 115200 baud`).

### Tools & Hardware Used
- **Board:** Digilent Nexys A7-100T (`xc7a100tcsg324-1`)
- **Vivado IPs:** Clocking Wizard (`clk_wiz_0`: `100 MHz -> 90 MHz`), 3x Block Memory Generator Single-Port ROMs (`conv1_weights_rom`, `fc_weights_rom`, `frame_img_rom`)
- **Host Automation:** Python `pyserial` + `struct` (`fpga-implementation/shared/run_20_tiles_hex.py`) streaming `tiles_20x16384.hex` (`20 x 16,384 = 327,680` pre-quantized bytes)

### Code Changes From Previous Version (v1 Single-Tile Sim $\to$ v2 Live 20-Tile FPGA)

| File | Previous Version (v1) | Updated Version (v2) | Why It Changed |
| :--- | :--- | :--- | :--- |
| **`openpulse_top.v`** | `frame_dout` hardwired to static `frame_img_rom` (or sim-only `` `ifdef SIM_FRAME_OVERRIDE ``); ROMs instantiated without `.ena` | Added hardware ports `ext_frame_en`, `ext_frame_data`, and `frame_addr_out`; tied `.ena(1'b1)` on all 3 ROM IPs | Enables live external frame-buffer streaming and clears Vivado `[Synth 8-4442]` & `[Opt 31-67]` errors during Implementation |
| **`nexys_a7_vis_top.v`** | Counted `16,384` UART RX bytes and pulsed `core_start` while discarding `rx_byte_data` | Added `(* ram_style = "block" *) reg [7:0] uart_frame_ram [0:16383]` (1-cycle synchronous read) wired to `openpulse_top`; instantiated `clk_wiz_0` | Stores each incoming UART tile in on-chip BRAM so Tiles 0–19 run on live pixels rather than static ROM; clears `[Synth 8-439]` |
| **`tb_openpulse_top.v`** | Simulated 1 static tile per run | Loops over `NUM_TILES = 20` from `tiles_20x16384.hex` | Verifies multi-tile reset behavior and batch logits (`10.45 ms` total sim time) |
| **`run_20_tiles_hex.py`** | Single-image `run_fpga_uart_test.py` converted PNGs (`0–255 -> 0–127`) | Streams raw `16,384`-byte slices directly from `tiles_20x16384.hex` via `pyserial` and unpacks the 9-byte reply (`[is_cloudy, logit32, cycles32]`) | Eliminates 50% double-scaling caused by saving pre-quantized `0–127` bytes as PNGs and re-scaling |

### How to Add & Recreate the 20-Tile FPGA Implementation

1. **Set Up the Vivado Project (`xc7a100tcsg324-1`):**
   - Add `nexys_a7_vis_top.v` (**Set as Top**), updated `openpulse_top.v`, `systolic_array_4x4.v`, `mac_pe.v`, and `vpg_top.v` under **Design Sources**.
   - Add `fpga-implementation/shared/nexys_a7_constraints.xdc` under **Constraints**.
2. **Generate the 4 Vivado IPs:**
   - **Clocking Wizard (`clk_wiz_0`):** `100 MHz` input (`clk_in1`), `90 MHz` output (`clk_out1`, or `85 MHz` for clean setup timing closure), with `reset` and `locked` enabled.
   - **Block Memory Generator ROMs:** `conv1_weights_rom` (`8x36`), `fc_weights_rom` (`8x16384`), and `frame_img_rom` (`8x16384`), 1-cycle read latency.
3. **Verify 20-Tile Behavioral Simulation (Optional):**
   - Add `tb_openpulse_top.v` and `tiles_20x16384.hex` under **Simulation Sources** and run `run all` (`52,264` cycles/tile, `14 CLOUDY`, `6 CLEAR`).
4. **Generate Bitstream & Program Nexys A7:**
   - Ensure no simulation-only `` `define `` flags are active, click **Generate Bitstream**, open **Hardware Manager -> Auto connect**, and program `xc7a100t_0`.
5. **Run Automated 20-Tile UART Test:**
   - Check the board's COM port in Windows Device Manager (e.g., `COM4`) and run from `fpga-implementation\shared`:
     ```powershell
     python run_20_tiles_hex.py COM4
     ```

### 20-Tile Verification Results (Vivado Sim vs. Live Nexys A7 Hardware)

| Metric | Vivado Behavioral Simulation | Live Nexys A7 Hardware (`COM4` UART) |
| :--- | :---: | :---: |
| **Tiles Processed** | 20 (`Tile 0`–`Tile 19`) | 20 (`Tile 0`–`Tile 19`) |
| **Cycles per Tile** | `52,264` | `52,264` |
| **Classification Split** | `14 CLOUDY` / `6 CLEAR` | `12 CLOUDY` / `8 CLEAR` |
| **Sim-to-HW Agreement** | Baseline | **18 / 20 (`90%`)** — only borderline near-zero Tiles 1 & 5 flipped |

#### Live Nexys A7 20-Tile UART Output (PowerShell)

![Nexys A7 20-Tile Live FPGA UART Output](output%20screenshots/fpga%2020%20tile%20implementation%20output%20.png)

> **Timing Note (`xc7a100tcsg324-1`):** At `90 MHz`, `impl_1` reports `WNS = -0.128 ns` (`TNS = -0.393 ns`, 5 failing setup endpoints; Hold `0.012 ns` and Pulse Width `3.000 ns` pass). Lowering `clk_wiz_0` to **`85 MHz`** and setting `CLK_HZ = 85_000_000` in `nexys_a7_vis_top.v` closes timing cleanly.

---

## 13. Ongoing Work (Next Phase)

- **Nexys A7 Timing Closure & Bit-Exact Alignment:** Drop `clk_wiz_0` to `85 MHz` (`WNS >= 0.000 ns`) and align the 1-cycle BRAM read latency for 20/20 bit-exact hardware-to-simulation logit equality.
- **Infrared (IR) Implementation (Separate Folder):** Build a dedicated `infrared-implementation/` pipeline covering IR slicing, training, Python golden model, Vivado simulation, and FPGA deployment.
- **Live Optical Sensor Interface:** Replace UART host streaming with a real-time camera stream (MIPI CSI-2 / DVP).
- **Dynamic Weight Reloading:** Add a lightweight soft-core controller (RISC-V / MicroBlaze) to update `.coe` weights in orbit without full bitstream reflashing.

---

## 14. References & Institutional Acknowledgment

1. S. Mohajerani and P. Saeedi, "Cloud-Net: An End-To-End Cloud Detection Algorithm for Landsat 8 Imagery," *IEEE IGARSS*, 2019, pp. 1029–1032, doi: `10.1109/IGARSS.2019.8898776`.
2. S. Mohajerani, T. A. Krammer, and P. Saeedi, "A Cloud Detection Algorithm for Remote Sensing Images Using Fully Convolutional Neural Networks," *IEEE MMSP*, Aug. 2018, pp. 1–5, doi: `10.1109/MMSP.2018.8547095`.
3. G. Giuffrida et al., "CloudScout: A Deep Neural Network for On-Board Cloud Detection on Hyperspectral Images," *Remote Sensing*, vol. 12, no. 14, Art. no. 2205, Jul. 2020, doi: `10.3390/rs12142205`.
4. E. Rapuano et al., "An FPGA-Based Hardware Accelerator for CNNs Inference on Board Satellites," *Remote Sensing*, vol. 13, no. 8, Art. no. 1518, Apr. 2021, doi: `10.3390/rs13081518`.
5. R. Pitonak et al., "CloudSatNet-1: FPGA-Based Hardware-Accelerated Quantized CNN for Satellite On-Board Cloud Coverage Classification," *Remote Sensing*, vol. 14, no. 13, Art. no. 3180, Jul. 2022, doi: `10.3390/rs14133180`.
6. M. Sun et al., "FILM-QNN: Efficient FPGA Acceleration of Deep Neural Networks with Intra-Layer, Mixed-Precision Quantization," *ACM/SIGDA FPGA*, Feb. 2022, doi: `10.1145/3490422.3502364`.
7. L. Capogrosso and M. Magno, "TinyML Enhances CubeSat Mission Capabilities," *ACM/IEEE ICCPS*, 2026, arXiv: `2603.20174`.

```bibtex
@INPROCEEDINGS{38-cloud-1,
  author={S. {Mohajerani} and P. {Saeedi}},
  booktitle={IGARSS 2019 - 2019 IEEE International Geoscience and Remote Sensing Symposium},
  title={{Cloud-Net: An End-To-End Cloud Detection Algorithm for Landsat 8 Imagery}},
  year={2019},
  pages={1029-1032},
  doi={10.1109/IGARSS.2019.8898776}
}

@INPROCEEDINGS{38-cloud-2,
  author={S. Mohajerani and T. A. Krammer and P. Saeedi},
  booktitle={2018 IEEE 20th International Workshop on Multimedia Signal Processing (MMSP)},
  title={{A Cloud Detection Algorithm for Remote Sensing Images Using Fully Convolutional Neural Networks}},
  year={2018},
  pages={1-5},
  doi={10.1109/MMSP.2018.8547095},
  month={Aug}
}
```

### Institutional Acknowledgment
- **Supported by:** Center for RF, Remote Sensing and Data Analytics