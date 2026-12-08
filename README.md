# Secure FPGA-Based Electronic Voting Machine (EVM)

> **Project Domain:** Hardware Security & Digital VLSI Design (FPGA / Verilog HDL / Xilinx Artix-7)

A hardware-enforced, tamper-resistant **Electronic Voting Machine (EVM)** implemented in **Verilog HDL** on an **FPGA** (Xilinx Artix-7). A Finite State Machine (FSM) enforces voter authorization, one-hot candidate selection, duplicate-vote blocking, on-chip register tallying, 7-segment display readout, and UART/GSM status reporting.

---

## System Architecture

```mermaid
flowchart LR
    BTN["Candidate Push Buttons + Vote Enable + Reset"] --> CTRL["FSM Control & Tally Unit (evm_control)"]
    CTRL -->|Display Value| DISP["7-Segment Display Driver (seven_seg_display)"]
    CTRL -->|vote_done / duplicate_vote| GSM["UART / GSM Status TX (gsm_uart)"]
    CTRL -->|Status| LED["Debug LED"]
```

---

## Repository Structure

```text
fpga-secure-evm/
├── README.md
├── .gitignore
├── docs/
│   ├── PROJECT_DETAILS.md         # Abstract, literature survey, methodology, conclusion, references
│   └── HARDWARE_AND_WIRING.md     # Artix-7 hardware, peripherals, and XDC pin mapping
├── rtl/
│   ├── evm_control.v              # Authorization & anti-duplicate FSM + on-chip candidate tallies
│   ├── seven_seg_display.v        # 7-segment display decoder (candidates 1-3, confirmation, blank)
│   ├── gsm_uart.v                 # UART status transmitter for vote confirmation / duplicate alerts
│   └── fpga_evm_top.v             # Top-level module (fpgaevm)
├── constraints/
│   └── artix7_evm.xdc             # Xilinx Vivado package pin constraints
├── tb/
│   └── fpga_evm_tb.v              # Verilog HDL testbench
├── simulator/
│   ├── __init__.py
│   └── evm_sim.py                 # Behavioral Python FSM & 7-segment simulator + CLI
└── tests/
    └── test_fpga_evm.py            # Automated tests for FSM security, duplicate blocking & tallies
```

---

## Quickstart

### 1. Run Automated Security & FSM Tests

```powershell
python -m unittest discover -s tests -v
```

### 2. Run the Behavioral EVM Session Simulator CLI

```powershell
python -m simulator.evm_sim
```

### 3. Synthesize in Xilinx Vivado

Add all files in `rtl/` as design sources, `constraints/artix7_evm.xdc` as constraints, and `tb/fpga_evm_tb.v` as simulation source targeting an Artix-7 FPGA.
