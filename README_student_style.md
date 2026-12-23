# SWYNEX VLSI Internship -- Task 01

## Digital Controller Design and Simulation

### 1. Introduction

For this task, I designed a simple digital controller using Verilog HDL
and tested it in Xilinx Vivado. The controller has four inputs: `reset`,
`enable`, `input_a`, and `input_b`. It produces one output called
`output_y`.

### 2. Aim of the Task

The aim was to write the required logic in Verilog, run a behavioral
simulation, and check whether the output changes as expected for
different input combinations.

### 3. Software and Tools

-   Xilinx Vivado 2025.2
-   Verilog HDL
-   Vivado XSim Behavioral Simulator
-   Spreadsheet software to prepare the truth table and validation
    records

### 4. Working of the Controller

The output becomes 1 only when `reset` is 0 and the other three inputs
(`enable`, `input_a`, and `input_b`) are 1. If any of these conditions
is not met, the output remains 0 for defined binary inputs.

The Boolean expression is:

\[ Y = `\overline{reset}`{=tex} `\cdot `{=tex}enable
`\cdot `{=tex}input_a `\cdot `{=tex}input_b \]

The Verilog statement used is:

``` verilog
assign output_y = (~reset) & enable & input_a & input_b;
```

### 5. Assumptions

-   `reset` is active HIGH. When it is 1, the output is forced to 0.
-   `enable` must be 1 for the controller output to become 1.
-   Both `input_a` and `input_b` must be 1 for the output to become 1.
-   Each input and the output is a one-bit signal.
-   This is a combinational circuit, so no clock is needed.
-   `X` and `Z` are included only to see how the design behaves with
    four-state values in simulation. They are not normal 0 or 1 input
    values.
-   The design was tested in simulation; no physical FPGA board was
    used.

### 6. Steps Followed in Vivado

1.  I created the Verilog design file named `digital_controller.v`.
2.  I created a separate testbench named `digital_controller_tb.v`.
3.  I instantiated the controller module in the testbench as the DUT
    (Design Under Test).
4.  I applied different input combinations from the testbench.
5.  I ran Behavioral Simulation in Vivado using XSim.
6.  I added the input and output signals to the waveform window.
7.  I checked the output waveform against the expected results.

### 7. Test Cases

The testbench includes these test conditions:

  Test ID   Condition                                                     Expected output
  --------- ----------------------------------------------------------- -----------------
  TC01      Normal operation: reset=0, enable=1, input_a=1, input_b=1                   1
  TC02      Reset is activated                                                          0
  TC03      Enable is 0                                                                 0
  TC04      Input A is 0                                                                0
  TC05      Input B is 0                                                                0
  TC06      Input A is `X` (unknown)                                                  `X`
  TC07      Input B is `Z` (high impedance)                                           `X`

The observed values should be checked in the Vivado waveform and entered
in `validation_results.csv`. The two waveform screenshots are included
as simulation evidence. A test should be marked as passed only after its
observed output has been checked against the expected output.

**About missing or empty inputs:** The Verilog module has fixed one-bit
input ports. An empty cell in a CSV file is not exactly the same as an
`X` or `Z` value in Verilog simulation. The `X` and `Z` tests show how
the simulator handles unknown and high-impedance values. They do not add
a feature to detect or recover from missing input data. If a separate
empty-field test is required, it should be recorded as a data-file
validation test.

### 8. Files Included

-   `digital_controller.v` -- Verilog design file.
-   `digital_controller_tb.v` -- testbench file.
-   `truth_table.csv` -- truth table.
-   `validation_results.csv` -- test conditions and validation records.
-   `practice-data.csv` -- supplied practice data.
-   `data-dictionary.csv` -- description of the data fields.
-   `Task01_Waveform_Evidence.png` -- waveform screenshot for the
    initial test cases.
-   `Task01_Extended_Waveform_Evidence.png` -- extended waveform
    screenshot.

### 9. Limitations

-   I tested the design using Vivado simulation only.
-   I did not test it on a physical FPGA board.
-   The controller is combinational and does not use clock-based logic.
-   The `X` and `Z` tests show simulator behavior; they do not mean the
    circuit can detect physical faults.
-   The design does not contain a separate mechanism to detect or
    correct missing or invalid inputs.

### 10. Conclusion

I implemented the digital controller in Verilog and ran its behavioral
simulation in Vivado. The output is intended to become 1 only when reset
is 0 and enable, input A, and input B are all 1. I used the waveform
window and validation records to check the controller's behavior for the
test cases listed above.
