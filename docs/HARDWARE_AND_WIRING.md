# Hardware & Artix-7 Pin Mapping

## Hardware & Software Involved
- **FPGA Development Board:** Xilinx Artix-7
- **Inputs:** 3 candidate push buttons (`candidate_btn[2:0]`), voter authorization switch (`vote_enable`), master `reset`
- **Outputs:** 4-digit 7-segment display (`digit[3:0]`, `Seven_Seg[7:0]`), UART TX (`tx`) for GSM/status reporting, `led_debug`
- **Power Supply:** Regulated DC power supply / battery pack
- **Software:** Verilog HDL & Xilinx Vivado

## Artix-7 Package Pin Assignments (`constraints/artix7_evm.xdc`)

| Port | Package Pin | Direction | Function |
| :--- | :--- | :--- | :--- |
| `clk` | `N11` | Input | System clock |
| `vote_enable` | `K13` | Input | Presiding officer voter authorization enable |
| `reset` | `L14` | Input | Synchronous reset |
| `candidate_btn[0..2]` | `M12`, `L13`, `M14` | Input | Candidate 1, 2, 3 selection buttons |
| `digit[0..3]` | `F2`, `E1`, `G5`, `G4` | Output | 7-segment digit select |
| `Seven_Seg[0..7]` | `G2`, `G1`, `H5`, `H4`, `J5`, `J4`, `H2`, `H1` | Output | 7-segment cathode segments + DP |
