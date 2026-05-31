# Router 1x3 RTL Design and Verification using UVM

## Project Overview

This project implements and verifies a 1x3 Packet Router using Verilog RTL and SystemVerilog UVM methodology.

The router accepts packets from a single input port and routes them to one of three output ports based on the destination address embedded in the packet header.

## Features

- Verilog RTL Design
- FSM-Based Control Logic
- Three Output FIFOs
- Packet Routing Mechanism
- Synchronizer Logic
- Error Detection
- Soft Reset Support

## Verification Methodology

The design is verified using UVM with:

- Driver
- Monitor
- Sequencer
- Agent
- Environment
- Scoreboard
- Functional Coverage
- Constrained Random Testing

## Verification Features

- Directed Tests
- Randomized Packet Generation
- Functional Coverage Collection
- End-to-End Data Checking
- Protocol Compliance Checking

## Tools Used

- Verilog
- SystemVerilog
- UVM
- Cadence Xcelium
- Linux

## Project Structure

RTL/      -> RTL Source Files

TB/       -> UVM Verification Environment

DOCS/     -> Architecture and Design Documents

RESULTS/  -> Waveforms and Coverage Reports

## Verification Results

- Functional Coverage: 100%
- All testcases Passed
- Scoreboard Matches: PASS

## Author

Basavaraj Patil C R