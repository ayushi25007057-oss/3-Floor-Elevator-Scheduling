# 3-Floor-Elevator-Scheduling
3-Floor Elevator Control System

Overview

This project implements a 3-floor elevator control system using Verilog HDL. It manages floor requests, selects requests using a priority encoder, controls elevator movement, and operates the door through a finite state machine (FSM).

Features

- Supports 3 floors.
- Stores floor requests.
- Uses a priority encoder to select a pending request.
- Controls upward and downward movement.
- Opens the elevator door at the target floor.
- Includes an integrated top module and testbench.

Project Structure

3-Floor-Elevator-Scheduling/
│
├── design/
│   ├── priority_encoder.v
│   ├── request_register.v
│   ├── up_down_counter.v
│   ├── elevator_fsm.v
│   ├── floor_decoder.v
│   └── top_module.v
│
├── testbench/
│   ├── tb_priority_encoder.v
│   ├── tb_request_register.v
│   ├── tb_up_down_counter.v
│   ├── tb_elevator_fsm.v
│   └── tb_top_module.v
│
├──simulation/
│   ├── priority_encoder_waveform.png
│   ├── request_register_waveform.png
│   └── final_simulation.png
│
└── README.md
    
Design Modules

Module| Description
"priority_encoder"| Selects a pending floor request
"request_register"| Stores and clears floor requests
"elevator_fsm"| Controls elevator states and operation
"up_down_counter"| Tracks the current floor
"floor_decoder"| Decodes floor information
"elevator_top"| Integrates all design modules

Simulation

The design can be simulated using EDA Playground with a Verilog simulator.

1. Add the design Verilog files.
2. Add "tb_elevator_top.v" as the testbench.
3. Run the simulation.
4. Open the generated VCD file in EPWave to view the waveform.

Simulation Results

The "simulation/" folder contains the generated waveform file and waveform screenshot.

Tools Used

- Verilog HDL
- EDA Playground
- EPWave
- GitHub

Author

Verilog HDL Project – 3-Floor Elevator Control System
