\# FPGA-Based Password Security System



A digital password security system implemented using Verilog HDL on the Digilent Nexys A7-100T FPGA development board.



\## Project Overview



This project implements a hardware-based password authentication system using a Finite State Machine (FSM). Users enter a four-bit password through an onboard switch and push button. The system verifies the entered password and provides visual feedback through RGB LEDs and a seven-segment display.



\## Features



\- Four-bit password entry using onboard switches and push buttons

\- Password verification using a comparator

\- FSM-based authentication control

\- Failure counter for tracking incorrect attempts

\- Automatic lockout after three consecutive incorrect attempts

\- Reset functionality to clear the lockout

\- Seven-segment display for progressive password entry

\- RGB LED status indication:

&#x20; - Green – Access granted

&#x20; - Red – Incorrect password

&#x20; - Yellow – System locked



\## Hardware



\- Digilent Nexys A7-100T FPGA development board



\## Technologies



\- Verilog HDL

\- AMD Xilinx Vivado Design Suite

\- FPGA synthesis and implementation

\- RTL simulation



\## Project Structure



```text

FPGA-Password-Lock/

├── src/

├── constraints/

├── simulation/

├── docs/

├── .gitignore

└── README.md

```



\## Password Configuration



The current predefined password is `1011`.



The system enters lockout after three consecutive incorrect attempts. A hardware reset is required to restore normal operation.



\## Implementation



The design consists of modular Verilog components:



\- Password Register

\- Password Comparator

\- Password FSM

\- Failure Counter

\- Seven-Segment Display Controller

\- Nexys A7 Top-Level Module

\- Button Debouncing Logic



\## Future Improvements



\- Configurable password entry

\- Password masking on the seven-segment display

\- Additional authentication features



\## Author



Electrical and Electronic Engineering Undergraduate



\## Status



Completed and tested on physical FPGA hardware.

## Hardware Demonstration

[Watch the FPGA Password Lock Demonstration](https://drive.google.com/file/d/1vfl-Sc6bRM0RUS--Dti_iIqsTUJDMcvt/view?usp=sharing)
