Universal Asynchronous Receiver Transmitter (UART) 

A Universal Asynchronous Receiver Transmitter (UART) Transmitter implemented in Verilog HDL,
designed for FPGA simulation and verification in Xilinx Vivado. This project focuses on the
transmission (TX) part of UART communication - converting parallel data into serial format
with configurable baud rate timing.

FPGA: xc7s50csga324-1 (Spartan-7);

Clock Frequency: 100 MHz;

Baud Rate: 9600

In UART communication, two UARTs communicate directly with each other. The transmitting UART converts parallel data from a controlling device like a CPU into serial form, transmits it in serial to the receiving UART, which then converts the serial data back into parallel data for the receiving device. Only two wires are needed to transmit data between two UARTs. Data flows from the Tx pin of the transmitting UART to the Rx pin of the receiving UART:

When the receiving UART detects a start bit, it starts to read the incoming bits at a specific frequency known as the baud rate. Baud rate is a measure of the speed of data transfer, expressed in bits per second (bps). Both UARTs must operate at about the same baud rate. The baud rate between the transmitting and receiving UARTs can only differ by about 10% before the timing of bits gets too far off.

<img width="616" height="194" alt="image" src="https://github.com/user-attachments/assets/6edf9be9-6f84-4cb1-9057-04ab71ff4cae" />

<img width="625" height="230" alt="image" src="https://github.com/user-attachments/assets/b6d42129-62c3-44d4-bc2c-5214b99fd53d" />

 RTL schematic:
<img width="1024" height="519" alt="image" src="https://github.com/user-attachments/assets/01926263-5740-41fd-a56e-cf18ac7f65b8" />
OUTPUT:
<img width="1597" height="892" alt="image" src="https://github.com/user-attachments/assets/0b1ade11-38e8-4418-8029-be5882240d3e" />

Testcases:

Test Case 1: Transmitting 0x55 (0b01010101)

Test Case 2: Transmitting 0xAA (0b10101010)

Test Case 3: Transmitting 0x41 (ASCII 'A')

Test Case 4: Transmitting 0xFF (0b11111111)

Test Case 5: Transmitting 0x00 (0b00000000)

Test Case 6: Back-to-back transmission (0x12, 0x34)

testbench result
<img width="668" height="431" alt="image" src="https://github.com/user-attachments/assets/43dd098f-fa09-4de4-8ea5-4add3ea2c72d" />

<img width="775" height="406" alt="image" src="https://github.com/user-attachments/assets/0bde2815-8669-4908-b6dc-5ef82205a409" />


