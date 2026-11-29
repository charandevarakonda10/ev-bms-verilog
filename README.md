# Verilog based 4-Cell Battery Management system for Electric Vehicles
It Monitors 4 Lithium Ion cells, preotects from Over vvoltage, Under voltage, over temperature and does cell balancing
## Features
1. 4-Cell Voltage monitoring (20mV/count)
2. Over-Voltage protection (4.20V)
3. Under-Voltage protection (3.00V)
4. Over-Temperature Protection (60 degree Celcium)
5. Per-Cell Passive Balancing with Hysteresis (ON: 4.00 V, OFF: 3.96 V)
6. 3-State FSM: NORMAL --> BALANCING --> FAULT
7. Latched fault - requires reset to recover
## FSM STATES
|State | Contactor| Balancing | Fault |
|:-----|:--------|:-----------|:------|
|Normal|ON       | OFF        | 0     |
|Balancing| ON   | ON         | 0     |
|Fault | OFF     | OFF        | 1     |
## Files
- `design.sv` - Main synthesizable RTL
- `testbench.sv` - Waveform testbench (EPWave)
- `WAVES.jpg` - Output of the code
## How to run
1. Open EDA Playground
2. Paste `design.sv` in Design
3. Paste `testbench.sv` in Testbench
4. Select Icarus Verilog 12.0/Open EPWave after Run--> Run
5. Expected: `Waves generated: 0 error(s)`
## Tools used
Verilog, EDA Playground, EPWave, FSM Design, Power Electronics
