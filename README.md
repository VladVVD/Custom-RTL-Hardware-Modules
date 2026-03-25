# Custom RTL Hardware Modules (SystemVerilog)

![SystemVerilog](https://img.shields.io/badge/SystemVerilog-Hardware_Design-blue.svg)
![FSM](https://img.shields.io/badge/Architecture-FSM-orange.svg)
![Cryptography](https://img.shields.io/badge/Application-Crypto_Primitives-green.svg)

## Overview
This repository contains custom **Register-Transfer Level (RTL)** hardware modules written in SystemVerilog. The project demonstrates low-level digital logic design, resource optimization, and the implementation of Algorithmic State Machines (ASM). 

Understanding hardware execution at the clock-cycle level is a critical foundation for **Hardware Security**, reverse engineering, and analyzing side-channel vulnerabilities in secure elements.

## Modules Included

### 1. Binary GCD (Greatest Common Divisor) Coprocessor
* **File:** `gcd.sv`
* **Description:** A highly optimized hardware implementation of the binary GCD algorithm (Stein's algorithm). GCD is a foundational mathematical operation used extensively in Public-Key Cryptography (e.g., RSA key generation).
* **Architecture:** Uses a complex 10-state Finite State Machine (FSM) to compute the GCD using only bitwise shifts and subtractions, avoiding expensive division hardware.

**Algorithmic State Machine (ASM) Flowchart:**
![GCD FSM Diagram](./gcd_fsm.png)

### 2. Hardware Square Root Calculator
* **File:** `sqrt.sv`
* **Description:** A hardware module that computes the integer square root of a 32-bit input. 
* **Architecture:** Implemented using a digit-by-digit algorithm with a 3-state FSM (`INIT`, `COMP_D`, `SQRT`), carefully managing register assignments across clock cycles for optimal timing.
