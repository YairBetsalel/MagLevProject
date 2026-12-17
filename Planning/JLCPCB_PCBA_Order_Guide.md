# JLCPCB PCBA Order Guide & Complete Hardware Shopping List

This guide walks you through exporting your routed `100 × 60 mm` 2-layer PCB from **Autodesk Fusion**, uploading it to **JLCPCB** for factory assembly (**PCBA**), and ordering the off-board mechatronics parts.

---

## Step 1: Export Manufacturing Files from Autodesk Fusion

Open your saved, 0-error **2D PCB** (`MagLev_Controller`) in Autodesk Fusion:

### 1A. Export Gerbers (`.zip`)
1. Switch to the **Manufacturing** tab in the top ribbon.
2. Click **Export Gerber, NC Drill, Assembly and Drawing Outputs** (or **CAM Processor**).
3. Click **Process Job** and save the generated `.zip` file (this contains all copper, soldermask, silkscreen, outline, and drill files).

### 1B. Export Pick-and-Place / Centroid File (`CPL.csv`)
*(Export this directly from Fusion so it includes your exact updated `D1` position!)*
1. Still in the **Manufacturing** tab, click **Export Pick and Place** (Mount / Centroid).
2. Choose **CSV** format, **Top** side, units **mm**, and save as `MagLev_CPL.csv`.
3. Open `MagLev_CPL.csv` in a text editor or Excel and make sure the top header row matches JLCPCB's required column names:
   ```text
   Designator,Mid X,Mid Y,Layer,Rotation
   ```
   *(If Fusion exports `Name,X,Y,Angle` without a `Layer` column, rename the headers and add `Top` for the `Layer` column.)*

---

## Step 2: Upload & Configure on JLCPCB (`jlcpcb.com`)

1. Click **Instant Quote** → **Add Gerber File** → upload your `.zip` from Step 1A.
2. Verify the preview shows `100 × 60 mm`, `2 Layers`, `1.6 mm` FR-4, `1 oz` copper (default settings are great; choose any soldermask color).
3. Scroll down and toggle **PCB Assembly** → **ON**:
   - **PCBA Type:** `Standard` (needed for Through-Hole parts).
   - **Assembly Side:** `Top Side`.
   - **PCBA Qty:** `2` (lowest cost — you get 2 assembled boards + 3 bare spares!).
   - Click **Confirm** → **Next**.
4. **Upload BOM & CPL:**
   - **BOM File:** Upload [JLCPCB_BOM.csv](file:///Users/yairbetsalel/Documents/GitHub/MagLevProject/PCB/MagLev_Controller/JLCPCB_BOM.csv).
   - **CPL File:** Upload your `MagLev_CPL.csv` exported in Step 1B.
   - Click **Process BOM & CPL**.
5. **Verify Parts & Live Stock:**
   - JLCPCB will match every LCSC part number. If any SKU is out of stock, click the **Search / Replace** magnifying glass on that row and pick an in-stock equivalent with the same pitch/value.
   - **Optional upgrade for `D1`:** You can swap `1N5401` (`C460004`) for `1N5822` (`C8598`, 3A 40V Schottky, same `DO-201AD` footprint) for zero reverse-recovery ringing at `25 kHz`.
   - Leave `U1`, `U2`, and `TP1–TP3` **unchecked (Do Not Place)** so their plated through-holes stay open for your plug-in modules.
6. **Verify 3D Placement Preview:**
   - On the **Component Placement** screen, check that `Q1` (`IRLZ44N`), `D1` (`1N5401` cathode bar toward `J2.1`/`+12V`), `C1`/`C3` (`+` pin aligned with square pad), `J1`/`J2` (wire openings facing outward), and `LED1` align cleanly. Rotate any part 90°/180° in the viewer if needed, then checkout!

---

## Step 3: Off-Board Hardware Shopping List (Order While PCBs Ship)

| Item | Exact Spec | Qty | Notes |
|---|---|---|---|
| **Microcontroller** | `ESP32-S3-DevKitC-1` (`N16R8`, 2×22 pin) | 1 | Plugs into `U1` (order two 22-pin `2.54 mm` female headers if not included) |
| **Buck Converter** | `Mini-360` or `MP1584EN` `12V → 5V` fixed/adj module | 1 | **Set to `5.0 V` with a multimeter BEFORE plugging into `U2`!** |
| **Electromagnet** | `12V` Cylindrical Lifting Electromagnet, `Ø25 × 20 mm`, `M4` top thread | 1 | ~`5 kg` / `50 N` holding force (`~0.3–0.5 A` @ 12V) |
| **Hall Sensor** | `SS49E` Linear Hall-Effect Sensor (`TO-92S`) | 2–5 | Buy spares; solder to 3-wire `JST-XH` pigtail (`3V3 / GND / OUT`) |
| **Levitating Magnet** | Neodymium (`N35–N52`) Disc Magnet, `Ø15 × 5 mm` | 2–5 | Spares recommended |
| **Power Supply** | `12V DC 2A` Wall Adapter (`5.5 × 2.1 mm` barrel plug) | 1 | Center-positive |
| **Panel Barrel Jack** | `5.5 × 2.1 mm` DC Barrel Jack, `Ø8 mm` panel-mount | 1 | Mounts in rear wall of `Electronics_Box`, wires to `J1` |
| **JST-XH 3-Pin Cable** | `2.54 mm` JST-XH 3-pin female pigtail (`≥ 30 cm`) | 1 | Connects `SS49E` down the right spine channel to `J3` |
| **Fasteners & Feet** | `M4 × 16 mm` countersunk screw (1×), `M3 × 8–10 mm` screws (12×), `Ø10 mm` stick-on rubber feet (4×) | 1 set | Secures electromagnet, PCB, box-to-base, and lid |
| **Hookup Wire** | `20–22 AWG` silicone wire (red/black, ~1 m) | 1 | Routes `J1` & `J2` coil leads up the left spine channel |
