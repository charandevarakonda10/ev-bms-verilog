#4-Cell EV Battery Management System (BMS) in Verilog
This is a synthesizable Verilog controller for a 4-cell Li-ion EV battery pack. It's built around a simple finite state machine (FSM) that handles basic safety cutoffs and passive cell balancing. I simulated and verified the design using Icarus Verilog on EDA Playground (with EPWave for checking the waveforms).
##What it does
* **Fault Protection:** Keeps an eye on Over-Voltage (OV), Under-Voltage (UV), and Over-Temperature(OT) in real time.
* **Passive Balancing with Hysteresis** Controls individual bleed switches (`bal_en[3:0]`) for each cell. I added a 40mV hysteresis band so the switches don't rapidly oscilate right at the threshold
* **Latched Faults:** If a critical fault trips, the controller immediately drops the main battery contactor (`contactor_on=0`), raises `fault_flag`, and locks itself in `ST_FAULT`. It won't recover until you manually trigger a reset (`rst`).
* **Self-Checking Testbench:** Includes an automated testbench that runs through the upcoming scenarios and prints PASS/FAIL results directly to the console
