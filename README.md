# RTL-Based-Hardware-Trojan-Detection
RTL-based Hardware Trojan Detection using Verilog HDL through differential testing, exhaustive verification and randomized testing.

# RTL-Based Hardware Trojan Detection Using Verilog

## Project Overview

This project demonstrates a basic RTL-based Hardware Trojan detection methodology using Verilog HDL.

An 8-bit Arithmetic Logic Unit (ALU) is designed as the reference circuit. A modified version of the ALU is then developed by intentionally introducing a conditional Hardware Trojan that alters the output when a specific combination of inputs is applied.

A differential testing approach is implemented to compare the outputs of both circuits and identify abnormal behaviour.

The project explores two verification techniques:
- Exhaustive Testing
- Randomized Testing

## Objectives

- Understand the fundamentals of Hardware Trojans.
- Design an 8-bit combinational ALU using Verilog HDL.
- Introduce a trigger-based Hardware Trojan into the ALU.
- Develop testbenches to compare clean and infected circuit outputs.
- Perform exhaustive verification across all possible input combinations.
- Investigate the limitations of randomized testing in detecting rare-trigger Trojans.

## System Design

### 1. Clean ALU

The reference ALU supports four operations controlled by a 2-bit select input.

| Select | Operation |
|---|---|
| 00 | Addition (A + B) |
| 01 | Subtraction (A - B) |
| 10 | Bitwise AND |
| 11 | Bitwise XOR |

Inputs:
- A: 8-bit operand
- B: 8-bit operand
- SEL: 2-bit operation selector

Output:
- Y: 8-bit result

### 2. Hardware Trojan Insertion

A conditional Hardware Trojan is introduced into a separate ALU implementation named `alu_trojan`.

**Trigger condition:**

```verilog
a == 8'hDE &&
b == 8'hAD &&
sel == 2'b00
```

**Payload:**

When the trigger condition is satisfied, the output is forcibly changed to `8'h00`, regardless of the original ALU result.

For all other input combinations, the modified ALU behaves identically to the clean ALU.

## Detection Methodology

Differential testing is used to identify abnormal circuit behaviour.

Both the clean and Trojan-infected ALUs receive identical input combinations. Their outputs are compared using the Verilog case-inequality operator (`!==`).

If the outputs differ, a discrepancy is reported.

### 1. Initial Functional Testing

Four manually selected test vectors are applied to verify the normal operation of the ALU and activation of the injected Trojan.

| A | B | SEL | Clean Output | Trojan Output |
|---|---|---|---|---|
| DE | AD | 00 | 8B | 00 |
| DC | AD | 01 | 2F | 2F |
| DE | AA | 10 | 8A | 8A |
| DB | AD | 11 | 76 | 76 |

### 2. Exhaustive Testing

Exhaustive testing evaluates every possible input combination.

Total input combinations:

256 × 256 × 4 = **262,144**

**Simulation Results:**

| Parameter | Result |
|---|---:|
| Total test cases | 262,144 |
| Total mismatches | 1 |
| Trojan detected | Yes |

Detected discrepancy:

| Input | Clean ALU | Trojan ALU |
|---|---|---|
| A = DE, B = AD, SEL = 00 | 8B | 00 |

The exhaustive test successfully identified the injected Trojan.

### 3. Randomized Testing

Randomized testing is performed using Verilog's `$random` system function.

A total of 10,000 randomized test cases are generated, and the outputs of both ALU implementations are compared.

**Simulation Results:**

| Parameter | Result |
|---|---:|
| Total randomized tests | 10,000 |
| Total mismatches | 0 |
| Trojan detected | No |

The randomized test failed to activate the Trojan during this simulation.

Since the Trojan has only one triggering combination among 262,144 possible combinations, its theoretical probability of activation in one uniformly distributed random trial is:

P = 1 / 262,144

For 10,000 independent uniformly distributed trials, the theoretical probability of detecting the Trojan at least once is approximately **3.74%**.

This illustrates why rare-trigger hardware modifications can escape detection during conventional randomized testing.

## Technologies Used

- Verilog HDL
- Xilinx Vivado
- XSim Simulator

## Repository Structure

```text
RTL-Based-Hardware-Trojan-Detection/
│
├── RTL/
│   ├── alu.v
│   └── alu_trojan.v
│
├── Testbenches/
│   ├── alu_initial_tb.v
│   ├── alu_exhaustive_tb.v
│   └── alu_random_tb.v
│
├── Simulation_Results/
│   ├── initial_test.png
│   ├── exhaustive_test.png
│   └── randomized_test.png
│
├── Documentation/
│   └── Hardware_Trojan_Report.docx
│
└── README.md
```

## Limitations

- Only one combinational Hardware Trojan is implemented.
- The trigger condition is known in advance.
- Detection relies on comparison with a trusted reference implementation.
- The project uses simulation-based verification.
- Physical side-channel characteristics such as power consumption, timing variations and electromagnetic leakage are not investigated.
- The design is a small educational ALU and does not represent the complexity of a commercial processor or integrated circuit.

## Future Scope

Potential extensions include:

- Implementing sequential Hardware Trojans.
- Exploring constraint-based random testing and directed test generation.
- Introducing functional coverage.
- Investigating formal verification and equivalence checking.
- Comparing synthesis area and timing characteristics.
- Extending the methodology to more complex cryptographic hardware.

## Key Learning Outcomes

Through this project, I gained practical experience in:

- Combinational digital circuit design using Verilog.
- Hardware Trojan triggers and payloads.
- Verilog testbench development.
- Differential testing.
- Exhaustive and randomized verification.
- Simulation waveform analysis.
- Understanding the limitations of random test generation.

## Conclusion

This project demonstrates a basic simulation-based approach to identifying a deliberately injected Hardware Trojan in an RTL design.

Exhaustive testing successfully identified the Trojan across all 262,144 input combinations, while randomized testing with 10,000 test cases failed to activate the rare trigger.

The project provided practical exposure to RTL design, hardware security fundamentals and digital verification methodologies.
