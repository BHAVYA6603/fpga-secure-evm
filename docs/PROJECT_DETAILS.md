# Secure FPGA-Based Electronic Voting Machine — Project Details

## 1. Abstract

This project presents the design and implementation of a secure FPGA-based Electronic Voting Machine (EVM) aimed at improving reliability, speed, and election integrity. Implemented directly in hardware using Verilog HDL and a Finite State Machine (FSM), the system prevents unauthorized access, multiple voting, and invalid simultaneous candidate selections. Vote counts are stored in on-chip FPGA registers, results and confirmations are output via a 7-segment display interface, and vote/duplicate events are transmitted over UART/GSM.

---

## 2. Motivation & Objectives

### Motivation
- Software-based microcontroller EVMs are exposed to firmware tampering and sequential execution bottlenecks.
- Implementing voting logic directly at the hardware gate/FSM level ensures deterministic behavior and tamper resistance.

### Objectives
1. Design a secure FPGA-based EVM with hardware-level FSM protection.
2. Prevent multiple voting per authorization cycle and reject invalid multi-button inputs.
3. Maintain accurate, tamper-resistant vote tallies in FPGA internal registers.
4. Provide real-time status and count display via 7-segment displays and UART/GSM telemetry.
5. Deliver a cost-effective, reconfigurable alternative to microcontroller EVMs.

---

## 3. Literature Survey

| Ref | Title & Author | Technique Used | Pros | Cons |
| :--- | :--- | :--- | :--- | :--- |
| 1 | *Design of Electronic Voting Machine using FPGA* — R. Kumar et al. | FPGA with FSM-based control | High speed, hardware security | Limited voter authentication |
| 2 | *Secure Electronic Voting System* — S. Gupta et al. | MCU with password protection | Simple design, low cost | Software vulnerability |
| 3 | *FPGA Based Voting Machine with Verilog HDL* — P. Singh et al. | Verilog HDL on FPGA | Deterministic, reconfigurable | Requires HDL expertise |
| 4 | *Biometric Enabled EVM* — A. Verma et al. | Fingerprint + MCU | Prevents multiple voting | Higher hardware cost |
| 5 | *Smart Voting System using ARM Processor* — K. Rao et al. | ARM Cortex controller | Fast multitasking | Less secure than FPGA |
| 6 | *FPGA Based Secure EVM with Encryption* — M. Patel et al. | FPGA + cryptographic logic | Tamper resistant | Increased design complexity |
| 7 | *Electronic Voting Machine using IoT* — L. Sharma et al. | IoT + MCU | Remote monitoring | Network security risks |
| 8 | *FPGA Based Real-Time Voting System* — N. Reddy et al. | FPGA with real-time counters | Accurate counting, fast response | Limited scalability |
| 9 | *Secure E-Voting using FSM Architecture* — T. Das et al. | FSM-based FPGA design | Prevents invalid states | No biometric verification |
| 10 | *Comparative Study of EVM Platforms* — J. Thomas et al. | FPGA vs MCU analysis | Highlights FPGA advantages | No practical implementation |

---

## 4. Applications & Advantages

- **Applications:** Local/state/national elections, student council & university polls, corporate decision-making, societies/clubs, and hardware security research prototypes.
- **Advantages:** Hardware-level security, FSM duplicate-vote prevention, fast deterministic counting, reconfigurability across candidate counts, and low power consumption.

---

## 5. References

1. A. K. Agarwal, R. Sharma, and S. Verma, "FPGA Based Secure Electronic Voting Machine," *IEEE ICCSP*, pp. 112–116, 2018.
2. S. S. Reddy and K. N. Rao, "Design and Implementation of Electronic Voting Machine Using FPGA," *IEEE CONECCT*, pp. 1–5, 2017.
3. P. Patel, H. Shah, and M. Desai, "Secure Voting System Using FPGA with Voter Authentication," *IEEE ICAC*, pp. 245–249, 2019.
4. R. K. Gupta and S. Kumar, "FSM Based Electronic Voting Machine on FPGA," *IEEE Int. Conf. on VLSI Systems*, pp. 89–93, 2016.
5. M. S. Ali and N. Khan, "FPGA Implementation of Tamper-Proof Electronic Voting Machine," *IEEE ICETET*, pp. 310–314, 2018.
6. K. Balaji, P. Suresh, and V. Anand, "Hardware Oriented Secure E-Voting System Using FPGA," *IEEE ICPCSI*, pp. 756–760, 2020.
7. S. Chandra and A. Verma, "Design of Reconfigurable Electronic Voting Machine Using Verilog HDL," *IEEE ICCIC*, pp. 1–4, 2017.
8. J. R. Kumar and T. Prakash, "FPGA Based Real-Time Voting System with Result Display," *IEEE Smart Technologies*, pp. 522–526, 2019.
9. V. Singh and R. Mishra, "Secure and Reliable Electronic Voting Machine Using FPGA," *IEEE ICIP*, pp. 142–146, 2018.
10. P. N. Rao and S. Mallikarjun, "Design and Analysis of Electronic Voting Machine Using FPGA Technology," *IEEE ICCES*, pp. 998–1002, 2020.
