# 🛗 Smart Dual-Elevator Dispatcher (Verilog)

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Simulator](https://img.shields.io/badge/Simulator-ModelSim-green)
![Design](https://img.shields.io/badge/Logic-100%25%20Combinational-orange)
![Architecture](https://img.shields.io/badge/Level-Gate--Level%20%2B%20Structural-purple)

---

## 📝 Description

This project implements a **100% combinational** (clockless, latch-free) hardware controller for a dual-elevator system in an **8-floor building (Floors 0–7)** using Verilog. Given real-time elevator positions, busy flags, and floor call buttons, it instantly resolves the highest-priority target floor, dispatches the closest available elevator (breaking ties in favor of Elevator A), and outputs the exact travel distance and movement direction. All foundational arithmetic and selection modules are designed at the **gate level** and interconnected structurally.

---

## 🗺️ System Architecture Map

```text
req_floors[7:0] ──▶ [ priority_encoder_8to3 ] ──▶ target_floor[3:0] & temp_req
                                                        │
pos_a[2:0] ────────▶ [ abs_distance (A) ] ──▶ dist_a ───┤
pos_b[2:0] ────────▶ [ abs_distance (B) ] ──▶ dist_b ───┤
                                                        ▼
busy_a, busy_b ──────────────────────────▶ [ comparator_4bit + Decision ] ──▶ selected_elev
                                                        │
                 ┌──────────────────────────────────────┴──────────────────┐
                 ▼                                                         ▼
       [ mux_2to1_4bit (Pos) ]                                  [ mux_2to1_4bit (Dist) ]
                 │                                                         │
                 ▼                                                         ▼
       [ comparator_4bit (Dir) ]                              [ mux_2to1_4bit (Valid Mask) ]
                 │                                                         │
                 ▼                                                         ▼
          direction[1:0]                                             distance[3:0]
```

---

## 📂 Repository Map

```text
smart_elevator_dispatcher/
├── src/
│   ├── full_adder.v                # Gate-level 1-bit Full Adder
│   ├── mux_2to1_4bit.v             # Gate-level 4-bit 2:1 Multiplexer
│   ├── comparator_4bit.v           # Gate-level 4-bit Magnitude Comparator
│   ├── abs_distance.v              # Structural |floor_a - floor_b| (2's Complement)
│   ├── priority_encoder_8to3.v     # 8-to-3 Priority Encoder (Floor 7 = Highest)
│   └── smart_elevator_dispatcher.v # Top-level Structural Dispatcher
├── testbench/
│   ├── tb_abs_distance.v           # Unit testbench for abs_distance
│   └── tb_smart_elevator.v         # Full system testbench (9 scenarios)
├── waveforms/
│   └── ...                         # ModelSim wave screenshots (Unsigned/Binary Radix)
├── LICENSE
└── README.md
```

---

## 🔌 Top-Level I/O Map

| Port | Direction | Width | Encoding / Behavior |
| :--- | :---: | :---: | :--- |
| `pos_a`, `pos_b` | Input | 4-bit | Current floor of Elevator A & B (`0`–`7`) |
| `busy_a`, `busy_b` | Input | 1-bit | `0` = Free, `1` = Busy / Out of Service |
| `req_floors` | Input | 8-bit | Floor requests (`[7]` highest priority → `[0]` lowest) |
| `req_valid` | Output | 1-bit | `1` if active request **and** ≥1 elevator free, else `0` |
| `selected_elev` | Output | 1-bit | `0` = Elevator A (tie-breaker), `1` = Elevator B |
| `target_floor` | Output | 4-bit | Selected target floor (`0`–`7`) |
| `distance` | Output | 4-bit | `\|pos_sel - target_floor\|` (`0` when `req_valid = 0`) |
| `direction` | Output | 2-bit | `00` = STAY · `01` = UP · `10` = DOWN · `11` = Both Busy |

---

## 🚀 Quick Simulation (ModelSim)

```tcl
# 1. Compile all source and testbench files
vlog src/*.v testbench/*.v

# 2. Launch simulation
vsim work.tb_smart_elevator

# 3. Add signals & run
add wave *
run -all
```

---

## 👥 Contributors

* **Pooya Khalili**
* **Mohammad Hossein Sadati**

---

⭐ **If you found this project helpful or interesting, please give it a star!**