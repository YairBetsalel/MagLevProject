# Stage 2: Electrical Schematic, BOM & 2-Layer PCB Layout Guide (EasyEDA Pro)

This document defines the complete hardware schematic, Bill of Materials (BOM) with LCSC part numbers, pin-by-pin netlist, star-grounding topology, and 2-layer PCB layout rules for the **1-Axis MagLev Rig**, sized to drop directly onto the `M2.5` standoffs inside Stage 1's `Electronics_Box`.

---

## 1. System Architecture & Functional Block Diagram

```text
                        +12V_IN (2A)
  [12V Barrel Jack] ──► J1 ──► F1 (2.5A PTC) ──┬──► C1 (470uF) + C2 (100nF) ──► PGND
  (Panel Mount, Ø8mm)                          │
                                               ├──► J2 Pin 1 (COIL+) ──► [Electromagnet 12V]
                                               │                              │
                                               │    D1 (1N5401 Flyback) ◄─────┤ (Cathode to +12V,
                                               │                              │  Anode to Drain)
                                               │    Q1 (IRLZ44N MOSFET) ◄─────┘ (Drain)
                                               │      Gate ◄── R1 (100Ω) ◄──┬── GPIO5 (25 kHz PWM)
                                               │      Source ──► PGND       └── R2 (10kΩ) ──► PGND
                                               │
                                               └──► U2 (12V→5V Buck Module)
                                                        │ (5V Out + C3 100uF + C4 100nF)
                                                        ▼
                                                  [ESP32-S3-N16R8 DevKit]
                                                  (Onboard LDO → 3.3V_CLEAN)
                                                        │
        ┌───────────────────────────────────────────────┤ (3.3V_CLEAN + C5 10uF + C6 100nF)
        ▼                                               ▼
  J3 (SS49E Hall Sensor)                         GPIO4 (ADC1_CH3)
   Pin 1: 3.3V_CLEAN (w/ C7 100nF)                      ▲
   Pin 2: AGND                                          │ (HALL_FILT)
   Pin 3: HALL_RAW ──────► R3 (1kΩ) ────────────────────┴──► C8 (100nF C0G) ──► AGND

  STAR-GROUND TIE (NT1 / R5 0Ω): PGND ────────●──────── AGND (Single point at C1-/U2 GND)
```

### Key Electrical Design Decisions
1. **Two-Stage Clean Analog Supply:** The `12V → 5V` buck converter feeds the ESP32-S3 DevKit's `5V` pin; the DevKit's onboard linear regulator (`3.3V` LDO) then powers both the ESP32-S3 ADC reference and the ratiometric `SS49E` Hall sensor. This provides high PSRR against both buck switching ripple and `25 kHz` coil PWM transients.
2. **Safe Boot & Fast `25 kHz` Gate Drive (`IRLZ44N`):**
   - `R1 = 100 Ω` limits ESP32-S3 peak GPIO surge current to `3.3 V / 100 Ω = 33 mA` (safely below the `40 mA` absolute max) while keeping rise time `~170 ns` (`< 0.5%` of a `40 µs` period).
   - `R2 = 10 kΩ` pull-down is placed on the **MCU side** of `R1` (not after `R1`) so it does not form a voltage divider that lowers `V_GS`, while keeping the coil strictly **OFF** during ESP32-S3 reset/flashing.
3. **RC Anti-Aliasing Filter (`1 kΩ + 100 nF` C0G):**
   - Cutoff frequency: $f_c = \frac{1}{2\pi (1\text{ k}\Omega)(100\text{ nF})} \approx 1.59\text{ kHz}$.
   - Attenuates `25 kHz` coil PWM crosstalk by `-24 dB` (16×) while adding `< 2°` phase lag in the `10–50 Hz` mechanical levitation band.
   - Use **NP0/C0G** dielectric for `C8` to avoid voltage-coefficient nonlinearity and microphonic noise.
4. **Flyback Diode Note (`1N5401` vs. Schottky):**
   - `D1` uses the `1N5401` (`DO-201AD` axial footprint) per the hardware stack. Because `1N5401` is a standard-recovery diode ($t_{rr} \approx 2\text{ µs}$), if you later observe high-frequency drain ringing at `25 kHz`, a `SB340` / `1N5822` (`3A 40V` Schottky) is a direct drop-in replacement on the exact same `DO-201AD` footprint.

---

## 2. Locked ESP32-S3-N16R8 Pinout (Shared with Stage 3 Firmware)

| ESP32-S3 Pin | Signal Net | Function | Notes |
|---|---|---|---|
| `5V` (VIN) | `+5V` | Board power input from buck | Back-powered safely via DevKit's onboard Schottky diode |
| `3V3` | `+3V3` | Clean LDO output to `SS49E` | Decoupled with `C5` (`10 µF`) + `C6` (`100 nF`) |
| `GND` | `AGND` | Logic & analog ground | Connected to `PGND` only at Star-Ground tie `R5` |
| **`GPIO4`** (`ADC1_CH3`) | `HALL_FILT` | Filtered `SS49E` position input | **ADC1** channel (zero Wi-Fi/DMA conflict); `0.8–2.5 V` linear swing |
| **`GPIO5`** (LEDC Ch 0) | `PWM_COIL` | `25 kHz` PWM to `IRLZ44N` gate | Non-strapping pin; held `LOW` at boot by `R2` |
| **`GPIO6`** | `LED_STAT` | Status / Fault LED (via `R4 330 Ω`) | Solid = Levitating, Blink = Idle, Fast Blink = Thermal/Over-Duty Fault |
| **`GPIO7`** | `BTN_CAL` | Tactile calibration button (to `AGND`) | Internal pull-up; triggers automated `k_coil` crosstalk calibration |
| **USB-C (Native)** | `USB_D±` | Flashing & `500 Hz` telemetry | Faces right (`+Y`) aligned with `Electronics_Box` cutout |

---

## 3. Bill of Materials (BOM) — EasyEDA Pro / LCSC Ready

Search the **LCSC Part #** directly inside EasyEDA Pro (`Library` panel → LCSC) to place matching symbols and footprints:

| RefDes | Value / Part | Package / Footprint | Qty | LCSC Part # | Role |
|---|---|---|---|---|---|
| `U1` | `ESP32-S3-DevKitC-1` (N16R8) | 2×22-pin 2.54 mm female headers (`25.4 mm` row spacing) | 1 | `C124375` (2×22 pin hdr) | Main MCU (socketed for easy removal) |
| `U2` | `12V → 5V` Buck Module (Mini-360 / MP1584) | 4-pin 2.54 mm header footprint (`IN+/IN-/OUT+/OUT-`) | 1 | *Module / 2.54mm hdr* | Step-down `12V` to `5V` (`≥ 1A`) |
| `Q1` | `IRLZ44N` (Logic-Level N-MOSFET, 55V 47A) | `TO-220-3` (vertical w/ space for clip-on heatsink) | 1 | `C2507` / `C7521` | `25 kHz` low-side electromagnet driver |
| `D1` | `1N5401` (3A 100V Flyback Diode) | `DO-201AD` (axial, 15 mm pitch) | 1 | `C460004` | Inductive flyback clamp across coil |
| `F1` | `2.5A` Resettable PTC Fuse (16V+) | `1812` SMD (or radial `RXEF250`) | 1 | `C70136` | Input overcurrent / short-circuit protection |
| `C1` | `470 µF / 25V` Low-ESR Electrolytic | Radial `Ø8 × 11.5 mm` (`3.5 mm` pitch) | 1 | `C134791` | `12V` bulk reservoir for `25 kHz` PWM pulses |
| `C2, C4, C6, C7` | `100 nF / 50V` X7R Ceramic | `0805` SMD | 4 | `C49678` | High-frequency power & sensor decoupling |
| `C3` | `100 µF / 16V` Electrolytic | Radial `Ø6.3 mm` (`2.5 mm` pitch) | 1 | `C176591` | `5V` buck output bulk filtering |
| `C5` | `10 µF / 10V` X5R Ceramic | `0805` SMD | 1 | `C15850` | `3.3V` analog rail reservoir |
| `C8` | `100 nF / 50V` **NP0 / C0G** Ceramic | `0805` SMD | 1 | `C28233` | Anti-aliasing filter cap (low-drift C0G) |
| `R1` | `100 Ω` 1% | `0805` SMD | 1 | `C17408` | MOSFET gate current-limiting resistor |
| `R2` | `10 kΩ` 1% | `0805` SMD | 1 | `C17414` | MOSFET gate pull-down (safe boot) |
| `R3` | `1 kΩ` 1% | `0805` SMD | 1 | `C17513` | `SS49E` RC anti-aliasing filter resistor |
| `R4` | `330 Ω` 1% | `0805` SMD | 1 | `C17630` | Status LED current limiter |
| `R5` | `0 Ω` Jumper (or EasyEDA Net-Tie) | `1206` SMD | 1 | `C17888` | **Single-point Star-Ground tie (`PGND` ↔ `AGND`)** |
| `LED1` | Green/Blue Status LED | `0805` SMD | 1 | `C2297` | Levitation / fault status indicator |
| `SW1` | Tactile Switch (`6 × 6 mm` TH) | `SW-TH_6x6mm` | 1 | `C318884` | Manual `k_coil` calibration trigger |
| `J1` | 2-Pin `5.08 mm` Screw Terminal | `KF301-5.08-2P` | 1 | `C8465` | `12V` input from rear panel barrel jack |
| `J2` | 2-Pin `5.08 mm` Screw Terminal | `KF301-5.08-2P` | 1 | `C8465` | Electromagnet coil output (`COIL+ / COIL-`) |
| `J3` | 3-Pin `2.54 mm` JST-XH Header | `JST-XH-3P` (vertical) | 1 | `C158012` | `SS49E` Hall sensor cable (`3V3 / AGND / SIG`) |
| `TP1–TP3` | Test Points (`1.0 mm` thru-hole pads) | `TP_1.0mm` | 3 | *Standard pad* | Scope probes: `HALL_FILT`, `PWM_COIL`, `COIL-` |

---

## 4. Pin-by-Pin Schematic Netlist (EasyEDA Pro Wiring Checklist)

Wire your `Schematic1` sheet using explicit Net Labels (`+12V_RAW`, `+12V`, `+5V`, `+3V3`, `PGND`, `AGND`, `PWM_COIL`, `MOSFET_G`, `COIL_DRAIN`, `HALL_RAW`, `HALL_FILT`):

1. **Power Input (`PGND` Domain):**
   - `J1.1` → `+12V_RAW` → `F1.1`
   - `F1.2` → `+12V` → `C1.+`, `C2.1`, `D1.K` (Cathode), `J2.1` (`COIL+`), `U2.IN+`
   - `J1.2` → `PGND` → `C1.-`, `C2.2`, `Q1.S` (Pin 3 Source), `R2.2`, `U2.IN-`, `R5.1`
2. **PWM Actuator Stage:**
   - `U1.GPIO5` → `PWM_COIL` → `R1.1`, `R2.1`, `TP2`
   - `R1.2` → `MOSFET_G` → `Q1.G` (Pin 1 Gate)
   - `Q1.D` (Pin 2 Drain) → `COIL_DRAIN` → `J2.2` (`COIL-`), `D1.A` (Anode), `TP3`
3. **5V / 3.3V Logic & Star Ground (`AGND` Domain):**
   - `R5.2` → `AGND` → `U2.OUT-`, `C3.-`, `C4.2`, `U1.GND`, `C5.2`, `C6.2`, `J3.2`, `C7.2`, `C8.2`, `LED1.K`, `SW1.2`
   - `U2.OUT+` → `+5V` → `C3.+`, `C4.1`, `U1.5V`
   - `U1.3V3` → `+3V3` → `C5.1`, `C6.1`, `J3.1`, `C7.1`
4. **Hall Sensor & Anti-Aliasing Filter:**
   - `J3.3` → `HALL_RAW` → `R3.1`
   - `R3.2` → `HALL_FILT` → `C8.1`, `U1.GPIO4`, `TP1`
5. **Status & Calibration I/O:**
   - `U1.GPIO6` → `R4.1`; `R4.2` → `LED1.A`
   - `U1.GPIO7` → `SW1.1`

---

## 5. Exact 2-Layer PCB Outline & Component Placement Map

Designed to drop directly onto the 4 forward `M2.5` standoffs inside `Electronics_Box` (`X = 36.0..76.0 mm`, `Y = -42.0..+42.0 mm`):

### Board Outline (`BoardOutLine` Layer)
- **Dimensions:** **`84.0 mm` (width, X-axis in EasyEDA) × `40.0 mm` (height, Y-axis in EasyEDA)**, `1.6 mm` FR-4, `1 oz` (or `2 oz`) copper.
- **Origin `(0, 0)`:** Rear-Left corner of PCB (corresponds to `Box X = 36.0 mm, Box Y = -42.0 mm`).
- **Front-Corner Clearance Notches:** Cut `3.5 mm × 4.5 mm` corner chamfers/notches at `(0, 40)` and `(84, 40)` so the PCB clears the two front `M3` lid screw bosses (`Box X = 74.5, Y = ±42.0`).
- **4 × `M2.5` Mounting Holes (`Ø2.7 mm` NPTH, `5.5 mm` silkscreen keepout):**
  - `H1`: `(3.0, 3.0)` | `H2`: `(81.0, 3.0)` | `H3`: `(3.0, 37.0)` | `H4`: `(81.0, 37.0)`

### Top-View Floorplan (`84 mm × 40 mm`)

```text
      0mm (Left / -Y Power Wall)          28mm   32mm                         84mm (Right / +Y USB-C Wall)
  40mm +---[3.5x4.5 notch]---------------------------------------------------[3.5x4.5 notch]---+
       | (H3)                                                                             (H4) |
       |   [J2: COIL+/-]    [Q1: IRLZ44N]     │                                                |
       |   (near -Y vent)    [D1: 1N5401]     │        [U1: ESP32-S3-DevKitC-1]                |
  20mm |                                      │        (Mounted horizontally; USB-C  ════► USB-C
       |   [C1: 470uF]       [U2: 12V→5V]     │         flush at X=84, Y=20mm!)        Cutout! |
       |   [F1] [J1: 12V]   (Star Tie R5)     │                                                |
       | (H1)                 ◄── PGND │ AGND ──►   [R3+C8]  [J3: SS49E]   [SW1] [LED1]   (H2) |
   0mm +---------------------------------------------------------------------------------------+
            ▲ (Rear-Left: 12V Barrel Jack)             ▲ (Rear-Right: +Y Spine Wire Port)
```

---

## 6. EasyEDA Pro Star-Ground & Routing Rules (2-Layer Stackup)

1. **Physical Split (`X = 29 mm` Vertical Partition Line):**
   - Keep **all** `12V` / `PGND` switching components (`J1`, `F1`, `C1`, `C2`, `Q1`, `D1`, `J2`, `U2` input) strictly on the **left** (`X < 28 mm`).
   - Keep **all** `3.3V` / `AGND` sensitive circuits (`U1`, `J3`, `R3`, `C8`) strictly on the **right** (`X > 31 mm`).
   - **Never** route a `12V` or `COIL_DRAIN` trace into the right half, and **never** route `HALL_RAW` / `HALL_FILT` over the `PGND` copper pour.
2. **Ground Copper Pours (Bottom Layer + Top Layer):**
   - **Bottom Layer (Left, `X = 1..28.5 mm`):** Solid copper pour assigned to net **`PGND`**.
   - **Bottom Layer (Right, `X = 30.5..83 mm`):** Solid copper pour assigned to net **`AGND`** (keep completely unbroken underneath `R3`, `C8`, and `ESP32-S3`!).
   - Leave a clean **`2.0 mm` copper moat** (`X = 28.5..30.5 mm`) between the `PGND` and `AGND` pours on both layers.
   - Bridge the moat at **one single location** with `R5` (`0 Ω` 1206) right next to `C1` negative terminal / `U2` ground (`X ≈ 29.5 mm, Y ≈ 12 mm`).
3. **Trace Widths (`1 oz` Copper, `< 10°C` Rise at `2.5 A`):**
   - `+12V_RAW`, `+12V`, `COIL_DRAIN`, `PGND`: **`2.0 mm` (`80 mil`)** minimum (use polygon pours where possible).
   - `+5V`, `+3V3`: **`0.8 mm` (`32 mil`)**.
   - `PWM_COIL`, `MOSFET_G`: **`0.4 mm` (`16 mil`)** — keep the gate loop (`U1.GPIO5` → `R1` → `Q1.G`) short and direct (`< 25 mm`).
   - `HALL_RAW`, `HALL_FILT`: **`0.3 mm` (`12 mil`)**, routed directly over the `AGND` bottom plane; place `C8` within `5 mm` of `U1.GPIO4`.
4. **Minimize the High-`di/dt` Flyback Loop:**
   - Place `D1` (`1N5401`), `Q1` (`IRLZ44N`), `J2` (`COIL+/-`), and `C1` (`470 µF`) tightly clustered in the upper-left corner so the `12V → COIL → Q1 → PGND → C1` switching loop encloses the smallest possible area (minimizes radiated magnetic/EMI pickup into the Hall sensor).
5. **EasyEDA Pro DRC Settings (JLCPCB Standard 2-Layer):**
   - Min trace width: `0.15 mm` (`6 mil`) | Min clearance: `0.15 mm` (`6 mil`) | Copper-to-board-edge: `0.4 mm` | Min via: `0.6 mm OD / 0.3 mm ID` (add 4–6 stitching vias on `PGND` near `Q1.S` and `C1.-`).
   - Run **Tools → DRC** before exporting Gerbers (`File → Export → PCB Fabrication File (Gerber)`).
