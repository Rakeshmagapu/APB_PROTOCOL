# 🚀 APB UVM Verification Project

![Banner](docs/apbbanner.png)

## 📌 Project Overview

This project implements a complete UVM-based verification environment for the AMBA APB (Advanced Peripheral Bus) protocol.

The environment verifies APB read and write transactions using constrained-random stimulus, functional coverage, scoreboard-based checking, and SystemVerilog Assertions (SVA).

The verification environment follows industry-standard UVM methodology and demonstrates protocol verification techniques widely used in SoC design verification.

---

## 🎯 Verification Objectives

✅ Verify APB Write Transactions

✅ Verify APB Read Transactions

✅ Verify Address Decoding

✅ Verify Data Integrity

✅ Verify Consecutive Transactions

✅ Verify Protocol Timing

✅ Verify APB Handshake Signals

✅ Functional Coverage Closure

✅ Assertion-Based Verification

---

## 🏗️ UVM Architecture

```text
                    +----------------+
                    |      TEST      |
                    +-------+--------+
                            |
                            v
                    +----------------+
                    |      ENV       |
                    +-------+--------+
                            |
                            v
                    +----------------+
                    |     AGENT      |
                    +-------+--------+
                            |
                +-----------+-----------+
                |                       |
                v                       v
          +-----------+          +-----------+
          |  DRIVER   |          |  MONITOR  |
          +-----+-----+          +-----+-----+
                |                      |
                v                      |
          +-----------+                |
          | APB DUT   | <--------------+
          +-----------+
                |
                v
          +-----------+
          |SCOREBOARD |
          +-----------+
                |
                v
          +-----------+
          | COVERAGE  |
          +-----------+
```

---

## 📂 Project Structure

```text
APB/

├── APB_design.v
├── apb_intf.sv
│
├── apb_tx.sv
├── apb_drv.sv
├── apb_mon.sv
├── apb_sqr.sv
├── apb_agent.sv
│
├── apb_env.sv
├── apb_sbd.sv
├── apb_cov.sv
│
├── apb_seq_lib.sv
├── apb_test.sv
│
├── apb_assertions.sv
├── common.sv
│
├── top.sv
├── run.do
└── list.svh
```

---

## 🧩 UVM Components

### 📦 Transaction

Represents APB Bus Transactions

Fields:

- PADDR
- PWDATA
- PRDATA
- PWRITE
- PSEL
- PENABLE

---

### 🚗 Driver

Responsible for:

- Driving APB Bus Signals
- Generating Read Transactions
- Generating Write Transactions

---

### 👀 Monitor

Passively observes bus activity.

Captures:

- Address
- Write Data
- Read Data
- Transaction Type

and forwards transactions using Analysis Ports.

---

### 🎛️ Sequencer

Controls transaction flow between sequences and driver.

---

### 🏢 Agent

Encapsulates:

- Driver
- Monitor
- Sequencer

into a reusable APB verification block.

---

### 📊 Scoreboard

Reference model implemented using memory arrays.

```systemverilog
mem[tx.paddr] = tx.pwdata;
```

Features:

- Data comparison
- Match checking
- Mismatch reporting

---

## 📈 Functional Coverage

### Address Coverage

```systemverilog
ADDR_CP
```

Covers all APB addresses.

---

### Read/Write Coverage

```systemverilog
WR_EN_CP
```

Covers:

- Read Operations
- Write Operations

---

### Cross Coverage

```systemverilog
CROSS_CP
```

Crosses:

Address × Transaction Type

Ensures all addresses are accessed through both read and write operations.

---

## 🧪 Implemented Test Cases

### 1️⃣ Base Test

Basic APB transaction verification.

---

### 2️⃣ Multiple Write Test

Verifies:

- Multiple write transactions
- Address coverage

---

### 3️⃣ Multiple Read/Write Test

Verifies:

- Read after write
- Data integrity

---

### 4️⃣ Consecutive Read/Write Test

Verifies:

- Back-to-back APB transactions
- Protocol stability

---

## 🛡️ Assertion-Based Verification

The project includes SystemVerilog Assertions (SVA).

### Protocol Checks

#### PENABLE after PSEL

```systemverilog
$rose(pselx) |=> penable;
```

#### PSEL remains high during transfer

```systemverilog
penable |-> pselx;
```

#### Stable Address

```systemverilog
$stable(paddr);
```

#### Stable Write Data

```systemverilog
$stable(pwdata);
```

#### Transfer Completion

```systemverilog
(pselx && penable)
|-> ##[1:5] pready;
```

These assertions automatically detect protocol violations.

---

## 🔍 Scoreboard Validation

Expected values are stored during writes.

```systemverilog
mem[tx.paddr] = tx.pwdata;
```

Read values are compared against expected values.

```systemverilog
if(mem[tx.paddr] == tx.prdata)
```

Results:

- Match Count
- Mismatch Count
- Pass / Fail Status

---

## 🛠️ Tools Used

- SystemVerilog
- UVM
- QuestaSim
- ModelSim

---

## 🌟 Key Verification Features

✅ UVM Architecture

✅ APB Protocol Verification

✅ Assertion-Based Verification

✅ Functional Coverage

✅ Cross Coverage

✅ Scoreboard Checking

✅ Constrained Random Verification

✅ Multiple Test Scenarios

✅ Reusable Components

---

## 📚 Learning Outcomes

This project demonstrates practical experience with:

- AMBA APB Protocol
- UVM Methodology
- Scoreboard Design
- Functional Coverage
- Cross Coverage
- SystemVerilog Assertions
- Protocol Verification
- Verification Planning
- Coverage Closure

---

## 👨‍💻 Author

**Rakesh Magapu**

VLSI Design & Verification Engineer

SystemVerilog • UVM • RTL Verification • Functional Verification
