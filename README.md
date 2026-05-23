# Messaging Dramit

Messaging Dramit is a project written in Verilog.

The project helps Dramit see how many messages he can still send. In the story, Dramit can send a maximum of 15 messages. He gives the number of sent messages as a 4-bit binary input. The circuit lights LEDs to show the remaining number of messages.

<p align="center">
  <img src="dramit.jpg" alt="Dramit" width="250">
</p>

## Project Story

Dramit has a Sending Stone. He can use it to send messages to his friend. However, he can send only 15 messages in total.

Dramit can write the number of sent messages in binary form, but he does not want to read the remaining number in binary. So, this circuit uses LEDs to show the remaining messages.

For example, if Dramit enters `3` in binary, then 12 LEDs turn on. This means he has 12 messages left.

<p align="center">
  <img src="drago2.png" alt="Messaging Dramit story" width="550">
</p>

## Project Purpose

The aim of this project is to design a gate level Verilog module.

The module takes a 4-bit input named `sent`.

```verilog
input [3:0] sent
```

This input shows how many messages are already sent.

The module gives a 15-bit output named `remaining`.

```verilog
output [14:0] remaining
```

This output shows the remaining messages by turning LEDs on.

## How It Works

The basic idea is:

```text
remaining messages = 15 - sent messages
```

However, this project does not use a direct subtraction operation. The design is written with gate-level Verilog.

This means the circuit is created using basic logic gates such as:

```verilog
not
and
or
```

## Example Output

| Sent Messages | Remaining Messages | LED Result |
|---:|---:|---|
| 0 | 15 | 15 LEDs are on |
| 1 | 14 | 14 LEDs are on |
| 3 | 12 | 12 LEDs are on |
| 7 | 8 | 8 LEDs are on |
| 15 | 0 | No LED is on |

## Project Files

```text
Messaging-Dramit/
├── src/
│   └── msg_cntr.v
├── sim/
│   └── tb_msg_cntr.v
├── constraints/
│   └── constraint.xdc
├── dramit.jpg
├── drago2.png
├── .gitignore
└── README.md
```

## Main Verilog Module

The main module is inside:

```text
src/msg_cntr.v
```

The module name is:

```verilog
msg_cntr
```

It has one input and one output:

```verilog
input  [3:0]  sent
output [14:0] remaining
```

## Simulation

The testbench file is inside:

```text
sim/tb_msg_cntr.v
```

The testbench is used to check the output values in simulation.

## Constraint File

The FPGA constraint file is inside:

```text
constraints/constraint.xdc
```

This file connects the Verilog input and output signals to the FPGA board switches and LEDs.
