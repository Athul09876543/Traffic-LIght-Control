


A robust, synthesizable **Traffic Light Controller** implemented in Verilog using an industry-standard **Two-Always-Block Finite State Machine (FSM)** design pattern. The circuit translates a high-frequency master clock into human-scale timing intervals to manage a standard intersection light sequence safely and predictably.



## 📌 Features
* **Two-Always-Block FSM Architecture:** Decouples sequential state transitions from combinational output logic, preventing race conditions and eliminating unwanted latches.
* **On-Chip Frequency Division:** Uses a 27-bit counter to divide a high-frequency board clock down to a slow internal clock (`clkn`).
* **Parameterized Design:** State durations are easily adjustable using Verilog parameters (`TIME_G`, `TIME_W`, `TIME_S`).
* **Safe State Recovery:** Includes an active-high synchronous reset (`RST`) that safely initializes the system to the `GO` state.

---

## 🏗️ Hardware Architecture

### State Sequence Loop

 [GO] (Green: 10s) ──> [WAIT] (Yellow: 5s) ──> [STOP] (Red: 10s) ──> [WAIT_2] (Yellow: 5s) ──> Loops back to [GO]



### Inputs and Outputs

| Signal Name | Direction | Width | Type | Description |
| --- | --- | --- | --- | --- |
| `CLK` | Input | 1 | `wire` | Global High-Frequency Master Clock |
| `RST` | Input | 1 | `wire` | Synchronous Reset (Active-High) |
| `RED` | Output | 1 | `reg` | Red Light Control Signal |
| `GREEN` | Output | 1 | `reg` | Green Light Control Signal |
| `YELLOW` | Output | 1 | `reg` | Yellow Light Control Signal |

---




## 🔮 Future Enhancements

* **Sensor Integration:** Add inputs for crosswalk buttons or vehicle detection loops to implement adaptive traffic control.
* **SoC Compatibility:** Wrap the design in an **AXI-Lite** interface wrapper to integrate it into processor-based SoC platforms.



