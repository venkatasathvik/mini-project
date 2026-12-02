# OpenPulse: TPU-Inspired INT8 CNN Accelerator on FPGA for CubeSat Edge-AI

## 1. Project Overview

**OpenPulse** is an open-source, TPU-inspired FPGA hardware accelerator designed to replace the conventional onboard payload processing unit of a **1U CubeSat** ($10 \times 10 \times 10\text{ cm}$ nanosatellite). Earth-observation CubeSats face severe radio downlink bottlenecks because transmitting raw, cloud-covered satellite images wastes limited battery reserves and short ground-station pass windows.

### What We Are Doing & How It Works

Instead of downlinking raw imagery or attempting to run high-power GPUs that overheat in the vacuum of space, OpenPulse executes a lightweight **INT8 Convolutional Neural Network (CNN)** directly in FPGA silicon to classify $128 \times 128$ optical satellite tiles as **CLEAR (`0`)** or **CLOUDY (`1`)** in real time, discarding cloud-obscured frames before they reach the radio transceiver:

1. **Two-Stage Domain-Adapted Training (Software):** A hardware-constrained, bias-free Micro-CNN (`Conv2D 1 -> 4, 3x3` -> `ReLU` -> `2x2 MaxPool` -> `FC 16,384 -> 1`) is pretrained on Landsat 8 (`38-Cloud`) tiles and chronologically domain-adapted on midday **FY-2H geostationary satellite** visible-channel telemetry (Feb 1 – Apr 20 training; Apr 21 – May 20 strictly unseen testing).
2. **Symmetric INT8 Quantization & Golden Locking:** Trained weights are quantized symmetrically to signed 8-bit integers (`Zero-Point = 0`) and exported as Xilinx `.coe` memory initialization files alongside bit-exact integer reference logits.
3. **Zero-DRAM Streaming RTL Architecture (Hardware):** A $4 \times 4$ **Weight-Stationary Systolic Array** (16 Processing Elements) paired with rotating 3-row line buffers, sign-bit ReLU, on-the-fly $2 \times 2$ Max-Pooling, and a dedicated 48-bit DSP48E1 fully connected MAC streams $128 \times 128$ frames directly out of on-chip Block RAM on a **Spartan-7 (`xc7s50csga324-1`)** FPGA.

> **Current Project Status:** The full software pipeline, `.coe` quantization, Vivado behavioral RTL simulation (bit-exact match for both Clear and Cloudy frames), and post-implementation timing, area, and power verification at **90 MHz** are complete. **Physical FPGA board deployment (live hardware-in-the-loop output) is currently in progress.**

---

## 2. Why CubeSat? (Target Application & Mission Context)

### What Is a CubeSat?

A **1U CubeSat** is a standardized, miniaturized nanosatellite measuring $10 \times 10 \times 10\text{ cm}$ and weighing approximately $1.33\text{ kg}$. Launched into Low Earth Orbit (LEO) as cost-effective secondary rideshare payloads, CubeSats carry optical payloads for Earth observation, disaster tracking, environmental monitoring, and terrain mapping.

### Why CubeSat Is Our Target Application

CubeSats operate under three extreme hardware limits that directly justify a custom FPGA Edge-AI accelerator:

* **Strict Power Budget ($1\text{–}2\text{ W}$):** Tiny body-mounted 1U solar panels strictly cap onboard payload compute wattage.
* **Zero Convection Cooling (Thermal Limit):** In the vacuum of space, heat can only leave via conduction and radiation—commercial GPUs ($15\text{–}70\text{ W}+$) rapidly overheat and fail.
* **Severe Radio Downlink Bottleneck:** LEO satellites have short line-of-sight windows over ground stations and low radio bandwidth. Because a large fraction of Earth is obscured by clouds at any moment, downlinking raw cloudy frames wastes scarce energy and transmission time.

> **Target Subsystem:** OpenPulse does **not** replace the CubeSat's solar/power system or radio transceiver—it specifically upgrades the **Onboard Payload Processing Unit**, filtering out cloud-covered sky/Earth tiles in orbit before transmission.

### Sample Satellite Sky & Cloud Imagery (Training & Unseen SkyPulse Validation)

| Clear Tile (Landsat 8 Golden Ref) | Cloudy Tile (Landsat 8 Golden Ref) | Unseen SkyPulse Clear (FY-2H) | Unseen SkyPulse Cloudy (FY-2H) |
| :---: | :---: | :---: | :---: |
| ![Landsat 8 Clear Tile](dataset/clear/tile_0000.png) | ![Landsat 8 Cloudy Tile](dataset/cloudy/tile_0000.png) | ![SkyPulse FY-2H Clear Tile](test_dataset_of_skypulse/clear/fy2h_test_clear_0000.png) | ![SkyPulse FY-2H Cloudy Tile](test_dataset_of_skypulse/cloudy/fy2h_test_cloudy_0000.png) |
| `dataset/clear/tile_0000.png` | `dataset/cloudy/tile_0000.png` | `fy2h_test_clear_0000.png` | `fy2h_test_cloudy_0000.png` |

---

## 3. What Kind of AI Model We Used (`OpenPulseCNN`)

To make onboard cloud screening possible on a low-power CubeSat FPGA, we built a custom **TinyML / Edge-AI** vision model called **`OpenPulseCNN`**:

* **Model Type:** A **Supervised, Shallow Convolutional Neural Network (Micro-CNN)**. Instead of using a massive deep network with dozens of layers (like ResNet or MobileNet), it uses just **one vision layer (`Conv1`)** and **one decision layer (`FC`)**.
* **What It Does (Binary Image Classification):** It acts as a fast visual gatekeeper. It does not draw bounding boxes around clouds (like YOLO) or label every individual pixel (like U-Net)—it looks at a single $128 \times 128$ grayscale satellite tile and makes one simple yes/no decision: **CLEAR (`0`)** or **CLOUDY (`1`)**.
* **How It Thinks in 4 Simple Steps:**
  1. **Scan for Visual Clues (`Conv1`):** Slides four tiny $3 \times 3$ stencils (`36` learned numbers total) across the image to spot cloud edges, brightness, and texture patterns.
  2. **Drop Negative Noise (`ReLU`):** Turns any negative filter response into `0` so only positive visual clues survive.
  3. **Zoom Out to Keep the Strongest Clues ($2 \times 2$ `MaxPool`):** Keeps only the highest value in every $2 \times 2$ block, shrinking the data by $75\%$ (from $128 \times 128$ down to $64 \times 64$) while preserving strong cloud signals.
  4. **Take One Weighted Vote (`FC` Layer):** Multiplies all `16,384` surviving clues ($4 \times 64 \times 64$) by their learned vote weights and adds them into a single final integer score (the logit)—**score $> 0$ predicts CLOUDY (`1`)**, and **score $\le 0$ predicts CLEAR (`0`)**.
* **How It Learned (Two-Stage Transfer Learning):** First, it was pretrained on general **Landsat 8 (`38-Cloud`)** satellite photos [1], [2] to learn basic cloud textures. Second, it was domain-adapted on midday **FY-2H** satellite imagery so it matches the exact camera lighting and contrast of our unseen SkyPulse test set.
* **How It Fits Inside an FPGA (Symmetric INT8 Post-Training Quantization):** After training in Python using decimals (`FP32`), every weight is rounded to a simple whole number (**INT8**, from `-128` to `+127`), with zero biases and no Batch Normalization. The entire trained AI brain contains only **`16,420` parameters ($\approx 16.4\text{ KB}$)**, allowing it to live completely inside the FPGA's built-in Block RAM and run strictly on fast, low-power integer math.

---

## 4. Repository Structure & File Directory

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
| `trainer/slicing.py` | Data Prep | Slices raw Landsat 8 `train_red` patches and `train_gt` masks into balanced $128 \times 128$ grayscale tiles inside `dataset/`. |
| `test_dataset_of_skypulse/slicing2.py` | Data Prep | Extracts midday (11:00–14:59 IST) Channel 4 visible frames from the FY-2H `.npy` archive with a strict chronological split (`Feb 1–Apr 20` -> `dataset_fy2h_train/`, `Apr 21–May 20` -> `test_dataset_of_skypulse/`). |
| `trainer/main_ai_engine.py` | AI Training | Trains `OpenPulseCNN` in two stages (Landsat 8 pretraining + FY-2H domain adaptation), evaluates unseen SkyPulse accuracy, and exports symmetric INT8 `.coe` weights. |
| `testing/coe_checker.py` | Verification | Parses `conv1_weights.coe` and `fc_weights.coe` to validate exact tensor counts (`36` and `16,384`), shapes, and signed INT8 bounds (`[-128, +127]`). |
| `testing/export_test_img_coe.py` | Verification | Converts golden $128 \times 128$ Clear and Cloudy test tiles into `0–127` INT8 `.coe` ROM initialization files (`test_clear_img.coe`, `test_cloudy_img.coe`). |
| `testing/golden_model_coe.py` | Golden Ref | Pure integer NumPy simulator reading the `.coe` files directly to compute exact hardware reference logits (`-1798483` Clear, `503389` Cloudy). |
| `output_coe_files/*.coe` | Memory Init | Master software-exported `.coe` files for Conv1 weights (36 B), FC weights (16 KB), and the two golden 16 KB test frames. |
| `hardware/coe_files/` | Memory Init | Working copy of the four `.coe` files bound to Vivado Block Memory Generator ROM IPs. |
| `hardware/rtl/mac_pe.v` | Verilog RTL | Single weight-stationary Processing Element executing pipelined signed INT8 MAC (`(act_in * weight_in) + psum_in`). |
| `hardware/rtl/systolic_array_4x4.v` | Verilog RTL | Parameterized $4 \times 4$ systolic array wrapping 16 `mac_pe` units with input skew and output de-skew registers for aligned 7-cycle outputs. |
| `hardware/rtl/vpg_top.v` | Verilog RTL | Single-clock $128 \times 128$ Video Pattern Generator streaming 16,384 pixel addresses aligned to 1-cycle BRAM read latency. |
| `hardware/rtl/openpulse_top.v` | Verilog RTL | Top-level accelerator integrating the 3 BRAM ROMs, `vpg_top`, rotating 3-row line buffers, `systolic_array_4x4`, ReLU, $2 \times 2$ MaxPool, 48-bit FC DSP48E1 MAC, and master FSM. |
| `hardware/sim/tb_systolic_array_4x4.v` | Testbench | Unit testbench verifying parallel 4-column MAC accuracy and skew/de-skew alignment on `systolic_array_4x4`. |
| `hardware/sim/tb_openpulse_top.v` | Testbench | Full-frame master testbench running $128 \times 128$ inference and checking bit-exact equality against the Python golden logits. |
| `hardware/constraints.xdc` | Constraints | Defines the primary `90 MHz` (`11.111 ns`) clock constraint (`sys_clk`) for Vivado Synthesis and Implementation. |
| `hardware/vivado_proj/` | Tool Project | Vivado project files and Out-of-Context Block Memory Generator IP cores targeting Spartan-7 (`xc7s50csga324-1`). |
| `output screenshots/*.png` | Proof Assets | Captured terminal logs, Vivado Clear/Cloudy waveforms, expanded $4 \times 4$ RTL schematic, and post-implementation Timing, Power, and Utilization reports. |

### AI Characteristics & Hardware Design Requirements

To run neural network inference inside a strict 1U CubeSat FPGA envelope with **zero external DRAM**, the AI model architecture is explicitly co-designed around the physical constraints of the Spartan-7 (`xc7s50csga324-1`) datapath:

| AI Model Characteristic | Locked Software Specification | Hardware Implementation Requirement | Why It Is Required in FPGA Silicon |
| :--- | :--- | :--- | :--- |
| **Input Frame Format** | Single-channel grayscale (Visible band), $128 \times 128$ pixels (`16,384` B) | Fits inside `frame_img_rom` (4.5 BRAM36) + 3-row rotating line buffers ($3 \times 128$ B) | Eliminates external DDR memory and limits sliding-window line-buffer storage to compact on-chip distributed RAM. |
| **Numeric Precision** | Symmetric INT8 weights (`[-128, +127]`), positive INT8 pixels (`[0, +127]`), `Zero-Point = 0` | Pure signed integer datapath (no FPU, no zero-point offset subtraction) | Avoids expensive FP32 multipliers and cuts logic, BRAM footprint, and dynamic switching power dramatically. |
| **Bias & Normalization** | `bias = False` across all layers; **no BatchNorm** | Direct multiply-accumulate (`(act * w) + psum`) with zero bias ROMs or dividers | Removes floating-point scaling/division hardware and keeps `mac_pe.v` minimal and deterministic. |
| **Convolutional Layer (`Conv1`)** | `Conv2d(1 -> 4, kernel = 3x3, padding = 1)` (`36` total weights) | Maps directly to the 4 columns of the $4 \times 4$ Weight-Stationary Systolic Array (3 passes/row) | Matches array width (1 column per output filter), stores all 36 weights in local FFs, and applies border zero-padding in hardware. |
| **Activation Function** | `ReLU` ($\max(0, x)$) | Single sign-bit multiplexer (`sum[19] ? 20'sd0 : sum`) | Requires virtually zero LUTs compared to non-linear approximations (Sigmoid, Tanh, or GELU lookup tables). |
| **Spatial Pooling** | $2 \times 2$ Max-Pooling (`stride = 2`), reducing output to $64 \times 64 \times 4$ | Executed on-the-fly during Pass 2 via signed magnitude comparators | Avoids buffering full $128 \times 128 \times 4$ feature maps on chip and reduces downstream FC weight memory by $4\times$ (64 KB to 16 KB). |
| **Fully Connected Head (`FC`)** | `Linear(16,384 -> 1)` with raw signed logit output (no Sigmoid in RTL) | Dedicated concurrent `20-bit x 8-bit -> 48-bit` DSP48E1 MAC + `fc_weights_rom` (4 BRAM36) | Streams 256 pooled features per odd-row pair while the next row convolves, adding zero stall overhead and removing Sigmoid hardware. |
| **Accumulation Bit-Width** | `int32` Conv1/Pool intermediates; `int64` FC reference accumulation | `20-bit` signed Conv1 partial sums; `48-bit` signed DSP48E1 FC accumulator | Prevents overflow or saturation across all `16,384` MAC terms, guaranteeing 100% bit-exact equivalence with Python. |
| **Binary Decision Boundary** | Threshold at `logit > 0` (`0` = Clear, `1` = Cloudy) | Single combinational sign check: `is_cloudy = (!fc_acc[47]) && (fc_acc != 0)` | Produces a 1-bit flight decision flag in a single cycle without post-processing software. |
| **Total Parameter Ceiling** | `16,420` total INT8 parameters (`36` Conv1 + `16,384` FC $\approx 16.04\text{ KB}$) | Entire model + test image fits in **8.5 / 75 BRAM36 tiles (`11.33%`)** | Ensures single-chip standalone execution at $0.139\text{ W}$, well inside the $1\text{–}2\text{ W}$ 1U CubeSat power budget. |

---

## 5. End-to-End System Architecture Flowchart

The flowchart below illustrates the complete OpenPulse hardware-software co-design pipeline—from satellite dataset preparation and symmetric INT8 weight export down to the zero-DRAM FPGA streaming datapath on Spartan-7 (`xc7s50csga324-1`):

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
        B1["frame_img_rom<br/>16,384 x 8-bit BRAM"] --> B2["vpg_top.v<br/>128x128 Pixel Streamer<br/>(1-Cycle BRAM Aligned)"]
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

## 6. How to Get the Software Part Working (From Start to Accuracy & Golden Verification)

Follow these steps from the root `mini-project/` directory to prepare the datasets, train the CNN, run unseen SkyPulse accuracy checks, and verify the hardware `.coe` files from scratch.

### Prerequisites

* Python 3.9+ with `torch`, `torchvision`, `numpy`, and `opencv-python` installed:

```powershell
pip install torch torchvision numpy opencv-python
```

### Step 1 — Slice Landsat 8 & FY-2H SkyPulse Datasets

1. Generate the balanced $128 \times 128$ Landsat 8 pretraining tiles (`dataset/clear` and `dataset/cloudy`):

```powershell
python trainer\slicing.py
```

2. Extract midday (11:00–14:59 IST) Channel 4 visible tiles from the FY-2H `.npy` archive with a strict chronological split (`Feb 1–Apr 20` -> `dataset_fy2h_train/`, `Apr 21–May 20` -> `test_dataset_of_skypulse/`):

```powershell
python test_dataset_of_skypulse\slicing2.py
```

### Step 2 — Train `OpenPulseCNN`, Run Accuracy Checks & Export `.coe` Weights

Run the main training and quantization engine:

```powershell
python trainer\main_ai_engine.py
```

* **What it outputs:**
  * Stage 1 (Landsat 8, 5 epochs) and Stage 2 (FY-2H Feb–Apr 20, 10 epochs) training losses.
  * **FY-2H Train Accuracy:** `99.78%` (`1,829 / 1,833`).
  * **Unseen SkyPulse Accuracy (Apr 21 – May 20):** **`78.10%`** (`781 / 1,000` — Clear: `76.40%`, Cloudy: `79.80%`).
  * Exports `output_coe_files/conv1_weights.coe` (`36` weights) and `output_coe_files/fc_weights.coe` (`16,384` weights).

> **Tip:** If you only want to re-verify accuracy without overwriting your locked Vivado `.coe` weights, comment out the two `export_quantized_coe(...)` lines at the bottom of `trainer/main_ai_engine.py` before running.

### Step 3 — Validate `.coe` Files & Generate Golden Hardware Logits

1. Verify exact weight counts, tensor shapes, and signed INT8 ranges (`[-128, +127]`):

```powershell
python testing\coe_checker.py
```

2. Export the two $128 \times 128$ golden test frames (`test_clear_img.coe` and `test_cloudy_img.coe`) for Vivado's `frame_img_rom`:

```powershell
python testing\export_test_img_coe.py
```

3. Run the pure-integer golden hardware simulator directly on the exported `.coe` files:

```powershell
python testing\golden_model_coe.py
```

* **Expected Locked Outputs:**
  * Clear (`tile_0000.png`): **`-1798483`** (`0xFFE48EAD`) -> **`CLEAR (0)`**
  * Cloudy (`tile_0000.png`): **`503389`** (`0x0007AE5D`) -> **`CLOUDY (1)`**

---

## 7. How to Get the Hardware Part Working (Working of the Hardware)

### Target Platform & Operating Specifications

* **Target Device:** Xilinx Spartan-7 **`xc7s50csga324-1`** (low-power 28 nm fabric, free Vivado Standard Edition).
* **Operating Frequency:** **90 MHz** (`11.111 ns` clock period, $F_{\max} = 91.66\text{ MHz}$).
* **Memory Architecture:** 100% on-chip static BRAM + distributed LUT-RAM line buffers (**zero external DDR/AXI overhead**).

### Step-by-Step Guide to Run the Hardware in Vivado

#### Step 1 — Create or Open the Vivado Project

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

#### Step 2 — Generate the 3 Block Memory Generator (BMG) ROM IPs

From **IP Catalog -> Block Memory Generator**, create three **Single Port ROM** IPs with **Enable Port Type = Always Enabled** and **both Output Registers unchecked** (*Total Port A Read Latency = 1 clock cycle*):

| Component Name | Port A Width | Port A Depth | `.coe` Initialization File |
| :--- | :---: | :---: | :--- |
| `conv1_weights_rom` | `8` | `36` | `hardware/coe_files/conv1_weights.coe` |
| `fc_weights_rom` | `8` | `16384` | `hardware/coe_files/fc_weights.coe` |
| `frame_img_rom` | `8` | `16384` | `hardware/coe_files/test_clear_img.coe` *(swap to `test_cloudy_img.coe` for Test 2)* |

Click **Generate** (*Out of context per IP*) for each ROM and wait for Out-of-Context synthesis to finish.

#### Step 3 — Run Behavioral Simulations

1. **Unit Check ($4 \times 4$ Systolic Array):** Set `tb_systolic_array_4x4` as Simulation Top -> **Run Behavioral Simulation**. Confirm Tcl Console prints:
   `PASS: 4x4 Systolic Array bit-exact and aligned!`
2. **Full-Frame Clear Image Test:** Set `openpulse_top` as Design Top and `tb_openpulse_top` as Simulation Top -> **Run Behavioral Simulation** -> type `run all` (or press **F3**) in the Tcl Console. Confirm output matches:
   `Final Logit (Dec): -1798483 | 0xFFE48EAD | CLEAR (0) | Total Clock Cycles: 52264`
3. **Full-Frame Cloudy Image Test:** Close simulation -> double-click `frame_img_rom` -> change `.coe` file to `test_cloudy_img.coe` -> right-click `frame_img_rom` -> **Reset Output Products** -> **Generate Output Products** -> re-run Behavioral Simulation (`run all`). Confirm output matches:
   `Final Logit (Dec): 503389 | 0x0007AE5D | CLOUDY (1) | Total Clock Cycles: 52264`

#### Step 4 — Run Synthesis, Implementation & Extract Reports

1. Close simulation and click **Run Implementation** in the Flow Navigator (do **not** run *Generate Bitstream* until physical board I/O pins are assigned).
2. Click **Open Implemented Design** to inspect:
   * **Report Timing Summary** (`WNS`, `WHS`, `WPWS`, failing endpoints)
   * **Report Utilization** (`Slice LUTs`, `Slice Registers`, `Block RAM Tile`, `DSPs`)
   * **Report Power** (`Total On-Chip Power`, `Junction Temperature`)
   * **RTL Analysis -> Open Elaborated Design -> Schematic** (expand `u_systolic_array` to inspect all 16 `mac_pe` blocks)

---

## 8. Automated Test Cases & Verification Suite

Every stage of OpenPulse is verified by automated, self-checking scripts and Verilog testbenches to guarantee zero drift between PyTorch training and FPGA silicon logic:

| Test Case ID | Test Name & Script / Module | What Is Automated & Tested | Expected Pass Criterion | Status |
| :---: | :--- | :--- | :--- | :---: |
| **TC-01** | **Unseen SkyPulse Generalization** (`trainer/main_ai_engine.py`) | Evaluates 1,000 strictly held-out chronological FY-2H tiles (500 Clear, 500 Cloudy from Apr 21 – May 20). | Overall accuracy $\ge 75\%$ with balanced per-class scores. | **PASS (`78.10%`)** |
| **TC-02** | **COE Weight Integrity Check** (`testing/coe_checker.py`) | Automatically parses exported hex `.coe` files back to signed INT8 arrays and validates shapes and bounds. | Exact counts (`36` Conv1, `16,384` FC) within `[-128, +127]`. | **PASS** |
| **TC-03** | **Golden Integer Reference** (`testing/golden_model_coe.py`) | Runs pure-integer Conv2D -> ReLU -> MaxPool -> FC forward pass directly from `.coe` weights on Clear & Cloudy tiles. | Cleanly separated signed logits (`-1798483` Clear, `503389` Cloudy). | **PASS** |
| **TC-04** | **$4 \times 4$ Systolic Array Unit TB** (`sim/tb_systolic_array_4x4.v`) | Injects `[10, 20, 30, 40]` across 4 distinct filter weight columns and checks simultaneous 7-cycle skew/de-skew alignment. | Exact aligned outputs: `c0=300, c1=100, c2=0, c3=200`. | **PASS** |
| **TC-05** | **Full-Frame Clear RTL TB** (`sim/tb_openpulse_top.v` + `test_clear_img.coe`) | Streams all 16,384 pixels through `openpulse_top` and asserts bit-exact logit equality on `done`. | `final_logit === -1798483` (`0xFFE48EAD`), `is_cloudy === 0`, `52,264` cycles. | **PASS** |
| **TC-06** | **Full-Frame Cloudy RTL TB** (`sim/tb_openpulse_top.v` + `test_cloudy_img.coe`) | Swaps `frame_img_rom` to Cloudy frame, streams all 16,384 pixels, and asserts bit-exact logit equality on `done`. | `final_logit === 503389` (`0x0007AE5D`), `is_cloudy === 1`, `52,264` cycles. | **PASS** |
| **TC-07** | **Post-Route Timing, Area & Power** (`constraints.xdc` @ 90 MHz) | Static Timing Analysis (STA), Place & Route utilization, and power analysis on `xc7s50csga324-1`. | `WNS > 0`, `WHS > 0`, `0` failing endpoints, Power $< 1\text{ W}$. | **PASS (`0.139 W`)** |

---

## 9. Simulation & Post-Implementation Outputs

> **Note:** All hardware metrics below represent **Vivado Behavioral Simulation and Post-Implementation (Place & Route) results** on `xc7s50csga324-1`. Physical FPGA board bring-up and live hardware-in-the-loop measurements are ongoing next steps.

### Software Validation, `.coe` Export & Golden Logits

* **FY-2H Training Accuracy (Feb 1 – Apr 20):** `99.78%` (`1,829 / 1,833`)
* **Unseen SkyPulse Validation Accuracy (Apr 21 – May 20):** **`78.10%`** (`781 / 1,000` — Clear: `76.40%`, Cloudy: `79.80%`)
* **Bit-Exact Golden Logits:** Clear = **`-1798483`** (`0xFFE48EAD`, `CLEAR (0)`), Cloudy = **`503389`** (`0x0007AE5D`, `CLOUDY (1)`)

![Unseen SkyPulse Accuracy Check](output%20screenshots/ai%20accrucy%20check.png)
![COE File Creation & Integrity Check](output%20screenshots/coe%20file%20creation.png)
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

## 10. Registered Outputs & 1U CubeSat Standards Compliance

All registered simulation and post-implementation metrics are verified below against standard **1U CubeSat Design Specification (CDS)** and Low Earth Orbit (LEO) operational envelopes:

| Parameter | Registered OpenPulse Output | 1U CubeSat Standard / Envelope | Compliance & Why It Matches CubeSat Standards |
| :--- | :--- | :--- | :--- |
| **Unseen Satellite Accuracy** | **78.10%** (Clear: 76.40% / Cloudy: 79.80%) | $\ge 75\%$ onboard pre-filtering gate | **PASS** — Reliably separates clear and cloud-covered FY-2H tiles without class bias, filtering out wasted downlink frames. |
| **Hardware-Software Equivalence** | **100% Bit-Exact** (`-1798483` / `503389`) | Zero arithmetic drift in flight logic | **PASS** — Deterministic integer RTL reproduces the verified software model bit-for-bit across all 52,264 cycles. |
| **Total On-Chip Power** | $0.139\text{ W}$ ($0.069\text{ W}$ Dynamic + $0.071\text{ W}$ Static) | $1\text{–}2\text{ W}$ total 1U orbital average power budget | **PASS** — Consumes only $\approx 7\%\text{–}14\%$ of a 1U CubeSat's entire solar power budget, leaving ample power for EPS, ADCS, and radio. |
| **Thermal Margin & Junction Temp** | $25.7^\circ\text{C}$ ($59.3^\circ\text{C}$ / $11.9\text{ W}$ thermal margin) | Passive conduction only (zero vacuum convection) | **PASS** — Sub-150 mW dissipation produces minimal self-heating ($0.7^\circ\text{C}$ rise over ambient), preventing thermal runaway in vacuum. |
| **Timing Closure & Clock Speed** | **90 MHz** (`WNS = +0.201 ns`, `WHS = +0.019 ns`, `0` violations, $F_{\max} = 91.66\text{ MHz}$) | Glitch-free synchronous flight timing | **PASS** — Meets Setup, Hold, and Pulse Width constraints with zero failing endpoints across all 6,426 paths. |
| **Inference Latency & Throughput** | $0.5807\text{ ms / tile}$ (`52,264` cycles, **1,722 FPS**) | Real-time pushbroom / frame camera capture | **PASS** — Classifies tiles in under $0.6\text{ ms}$ with zero OS jitter, easily keeping pace with orbital optical sensors before storage or transmission. |
| **Logic Footprint (LUTs & FFs)** | **2,917 LUTs (`8.95%`)** / **1,070 FFs (`1.64%`)** | Compact, low-cost COTS FPGA fabric | **PASS** — Over 90% of Spartan-7 logic remains free for telemetry framing, ECC/TMR fault-tolerance, or camera interfaces. |
| **Memory & DSP Footprint** | **8.5 / 75 BRAM36 (`11.33%`)** / **1 / 120 DSP (`0.83%`)** | Zero external DRAM; compact PCB footprint | **PASS** — Eliminates external DDR chips (saving PCB space, routing power, and radiation-sensitive external memory interfaces). |

---

## 11. Comparative Validation & Performance Benchmarks

To validate that OpenPulse delivers measurable mission and hardware improvements rather than standalone numbers, we benchmark our post-implementation Spartan-7 design (`xc7s50csga324-1` @ 90 MHz) across four independent axes: **mission downlink savings**, **published CubeSat Edge-AI accelerators**, **same-clock hardware architecture speedup**, and **conventional CubeSat processing systems**.

### A. System-Level Mission Baseline: Current 1U "Store-and-Forward" vs. OpenPulse

Evaluated directly on our **1,000 strictly unseen FY-2H SkyPulse tiles** (`500` Clear, `500` Cloudy from Apr 21 – May 20):

| Mission Metric (on 1,000 Unseen FY-2H Tiles) | Baseline 1U CubeSat (No Onboard AI) | **OpenPulse Onboard Pre-Filter** | Verified Improvement |
| :--- | :---: | :---: | :--- |
| **Tiles Transmitted to Ground** | `1,000` (all frames) | **`483`** (`382` clear + `101` missed clouds) | **`51.7%` downlink bandwidth & radio energy saved** |
| **Wasted Cloudy Tiles Blocked** | `0 / 500` (`0%`) | **`399 / 500` (`79.8%`)** | Eliminates nearly 4 out of 5 wasted cloud transmissions |
| **Useful Clear-Image Purity in Downlink** | `50.0%` (`500 / 1,000`) | **`79.1%` (`382 / 483`)** | **`+29.1%` ($1.58\times$) higher useful data per ground pass** |
| **Onboard Compute Power Penalty** | `0 W` | **`0.139 W`** ($0.0807\text{ mJ / tile}$) | Fits easily inside a $1\text{–}2\text{ W}$ 1U solar budget |

> **Engineering Trade-Off Note:** At the default `0` logit threshold, `118 / 500` clear tiles (`23.6%`) are falsely discarded. Because the RTL outputs the full signed `final_logit`, the decision boundary (`final_logit > T`) can be tuned in one line of Verilog to prioritize either higher clear-image retention or stricter cloud rejection.

### B. Published CubeSat Edge-AI Literature Benchmarks (Why Existing Accelerators Don't Fit 1U)

Comparison against peer-reviewed satellite cloud-detection hardware accelerators:

| System / Reference | Hardware Platform | Power | Latency / Tile | Energy / Inference | 1U CubeSat Fit ($1\text{–}2\text{ W}$ Budget) |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **CloudScout** (Giuffrida et al., *Remote Sens.* 2020) [3] | Intel Movidius Myriad 2 VPU | `1.8 W` | `325.0 ms` | `585.0 mJ` | Marginal (consumes nearly entire 1U budget; requires 2.1 MB weights + 121 MB RAM; built for 6U PhiSat-1) |
| **CloudScout FPGA** (Rapuano et al., *Remote Sens.* 2021) [4] | Xilinx Zynq UltraScale+ (ZU7EV) | `3.4 W` | `141.68 ms` | `481.7 mJ` | **Too high for 1U** ($24.5\times$ OpenPulse power) |
| **CloudSatNet-1** (Pitonak et al., *Remote Sens.* 2022) [5] | Xilinx Zynq-7020 FPGA (FINN) | `2.5 W` | `66.7 ms` (`15 FPS`) | `166.7 mJ` | **Too high for 1U** ($18.0\times$ OpenPulse power) |
| **STM32N6 TinyML CubeSat** (Capogrosso & Magno, *ICCPS* 2026) [7] | 800 MHz Cortex-M55 + NPU | — | `3.22 – 30.38 ms` | `0.68 – 6.45 mJ` | Fits power, but $8.4\times\text{–}80\times$ more energy/inference |
| **OpenPulse (Ours, Post-Impl @ 90 MHz)** | **Spartan-7 (`xc7s50csga324-1`)** | **`0.139 W`** | **`0.5807 ms`** | **`0.0807 mJ`** | **Fits 1U cleanly** ($\approx 7\%\text{–}14\%$ of budget, zero DRAM, $25.7^\circ\text{C}$) |

> **Scope Caveat:** CloudScout (`92%` OA) and CloudSatNet-1 run deeper multi-layer CNNs on larger $512 \times 512 \times 3$ multi-band inputs, yielding higher raw accuracy. OpenPulse deliberately trades multi-layer depth for a single-band $128 \times 128$, 16.4 KB Micro-CNN specifically to break below the **150 mW / zero-DRAM** barrier that prevents larger accelerators from flying on 1U CubeSats.

### C. Same-Clock Architectural Proof: Serial 1-MAC vs. OpenPulse $4 \times 4$ Systolic Array

To isolate the speedup of the **systolic array architecture itself** running the exact same `OpenPulseCNN` workload (`(128 * 128 * 4 * 9) + 16,384 = 606,208` total MAC operations) at the exact same **90 MHz** clock:

| Hardware Architecture (Same Model, Same 90 MHz Clock) | Cycles / Tile | Latency / Tile | Throughput | Verified Speedup |
| :--- | :---: | :---: | :---: | :---: |
| **Ideal Serial 1-MAC Engine** (1 MAC/cycle, zero stall overhead) | `606,208` | `6.7356 ms` | `148.5 FPS` | `1.00x` (Baseline) |
| **OpenPulse $4 \times 4$ Systolic Array + Concurrent FC DSP** | **`52,264`** | **`0.5807 ms`** | **`1,722.0 FPS`** | **`11.60x` Faster** |

### D. Qualitative Comparison: Current CubeSat Processing Systems vs. OpenPulse

| Evaluation Criterion | Current Standard CubeSat MCUs (e.g., ARM Cortex-M, TI MSP430) | Commercial Edge GPUs / Cloud TPUs | **OpenPulse FPGA Processing Unit (`xc7s50csga324-1`, Sim/Impl)** |
| :--- | :--- | :--- | :--- |
| **Compute Architecture** | Serial single-core scalar execution (1 instruction at a time) | Massive parallel ASIC/GPU arrays designed for ground/datacenter use | **Parallel $4 \times 4$ Weight-Stationary INT8 Systolic Array** (16 parallel MAC PEs + dedicated 48-bit FC DSP) |
| **Onboard CNN Inference** | Too slow for real-time 2D convolutions; forces raw "store-and-forward" operation | High throughput, but physically unusable inside a 1U CubeSat envelope | **Real-time $0.5807\text{ ms/tile}$ (1,722 FPS)** at 90 MHz, enabling live in-orbit cloud rejection |
| **Power & Thermal Fit (1U Vacuum)** | Low power (mW range), fits 1U envelope | $15\text{–}70\text{ W}+$; requires active cooling and overheats rapidly in space vacuum | **$0.139\text{ W}$ total on-chip power** ($25.7^\circ\text{C}$ junction temp); fits strict $1\text{–}2\text{ W}$ passive-cooled 1U budgets |
| **Memory & Determinism** | Limited SRAM; OS/interrupt scheduling introduces latency jitter | External DDR/HBM memory dependency and host OS driver overhead | **Zero external DRAM, zero OS jitter** — deterministic `52,264`-cycle hardware streaming from on-chip BRAM |
| **Downlink Bandwidth Impact** | Wastes scarce LEO ground-station passes transmitting cloud-obscured raw tiles | Not deployable in 1U class | **Filters cloudy tiles onboard**, saving `51.7%` downlink volume and boosting clear-frame purity by `+29.1%` |
| **Reconfigurability & Openness** | Fixed instruction pipeline; low parallel compute ceiling | Closed-source proprietary silicon / high licensing and cost barriers | **100% transparent "white-box" Verilog RTL**; adaptable to new missions/models by swapping `.coe` BRAM files |

---

## 12. Ongoing Work (Next Phase)

* **Full-Dataset INT8 & Batch RTL Verification:** Automated 1,000-image INT8 accuracy check and multi-image batch RTL simulation in Vivado.
* **Physical FPGA Hardware Deployment:** Pin assignment (`PACKAGE_PIN` / `IOSTANDARD`), bitstream generation, and UART/ILA hardware-in-the-loop validation on physical FPGA hardware.
* **Live Optical Sensor Interface:** Replacing static `frame_img_rom` test frames with a real-time camera stream (e.g., MIPI CSI-2 / DVP).
* **Dynamic Weight Reloading:** Adding a lightweight soft-core controller (RISC-V / MicroBlaze) to update `.coe` weights in orbit without full bitstream reflashing.

---

## 13. References & Institutional Acknowledgment

### Dataset & Literature References

1. S. Mohajerani and P. Saeedi, "Cloud-Net: An End-To-End Cloud Detection Algorithm for Landsat 8 Imagery," in *IGARSS 2019 - 2019 IEEE International Geoscience and Remote Sensing Symposium*, 2019, pp. 1029–1032, doi: `10.1109/IGARSS.2019.8898776`.
2. S. Mohajerani, T. A. Krammer, and P. Saeedi, "A Cloud Detection Algorithm for Remote Sensing Images Using Fully Convolutional Neural Networks," in *2018 IEEE 20th International Workshop on Multimedia Signal Processing (MMSP)*, Aug. 2018, pp. 1–5, doi: `10.1109/MMSP.2018.8547095`.
3. G. Giuffrida, L. Diana, F. de Gioia, G. Benelli, G. Meoni, M. Donati, and L. Fanucci, "CloudScout: A Deep Neural Network for On-Board Cloud Detection on Hyperspectral Images," *Remote Sensing*, vol. 12, no. 14, Art. no. 2205, Jul. 2020, doi: `10.3390/rs12142205`.
4. E. Rapuano, G. Meoni, et al., "An FPGA-Based Hardware Accelerator for CNNs Inference on Board Satellites: Benchmarking with Myriad 2-Based Solution for the CloudScout Case Study," *Remote Sensing*, vol. 13, no. 8, Art. no. 1518, Apr. 2021, doi: `10.3390/rs13081518`.
5. R. Pitonak, J. Mucha, L. Dobis, M. Javorka, and M. Marusin, "CloudSatNet-1: FPGA-Based Hardware-Accelerated Quantized CNN for Satellite On-Board Cloud Coverage Classification," *Remote Sensing*, vol. 14, no. 13, Art. no. 3180, Jul. 2022, doi: `10.3390/rs14133180`.
6. M. Sun, Z. Li, A. Lu, Y. Li, S.-E. Chang, X. Ma, X. Lin, and Z. Fang, "FILM-QNN: Efficient FPGA Acceleration of Deep Neural Networks with Intra-Layer, Mixed-Precision Quantization," in *Proc. 2022 ACM/SIGDA International Symposium on Field-Programmable Gate Arrays (FPGA '22)*, Feb. 2022, doi: `10.1145/3490422.3502364`.
7. L. Capogrosso and M. Magno, "TinyML Enhances CubeSat Mission Capabilities," in *Proc. 17th ACM/IEEE International Conference on Cyber-Physical Systems (ICCPS)*, 2026, arXiv: `2603.20174`.

#### Landsat 8 (38-Cloud) Dataset BibTeX

```bibtex
@INPROCEEDINGS{38-cloud-1,
  author={S. {Mohajerani} and P. {Saeedi}},
  booktitle={IGARSS 2019 - 2019 IEEE International Geoscience and Remote Sensing Symposium},
  title={{Cloud-Net: An End-To-End Cloud Detection Algorithm for Landsat 8 Imagery}},
  year={2019},
  volume={},
  number={},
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
  ISSN={2473-3628},
  month={Aug}
}
```

### Institutional Acknowledgment

* **Supported by:** Center for RF, Remote Sensing and Data Analytics
* **Affiliation:** BMSIT&M (BMS Institute of Technology and Management)