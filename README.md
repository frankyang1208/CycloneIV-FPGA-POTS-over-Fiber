# Cyclone IV FPGA POTS over Fiber

## Overview

This repository contains the first-generation FPGA development for a multi-channel Plain Old Telephone Service (POTS) over fiber optic communication platform based on the Altera Cyclone IV FPGA.

The FPGA designs were developed using Quartus II version 11.0 and support single-channel, two-channel, and four-channel telephone products, each available with or without additional I/O.

The platform supports both FXO-to-FXS telephone extension and FXS-to-FXS hotline communication over 1×9 optical transceivers. FPGA-based bit synchronization is used to transmit and receive codec data and telephone signaling across the optical link.

The product family includes DIN-rail and board-level hardware configurations.

## Platform Highlights

| Feature | Specification |
| --- | --- |
| FPGA family | Altera Cyclone IV |
| FPGA development tool | Quartus II 11.0 |
| Telephone channel options | 1, 2, or 4 POTS channels |
| Additional I/O | Versions with or without additional I/O |
| Telephone interfaces | FXO and FXS |
| Connection modes | FXO-to-FXS telephone extension; FXS-to-FXS hotline |
| Optical interface | 1×9 fiber optic transceiver |
| Optical communication | Bit-synchronized serial data transmission and reception |
| Transported information | Codec data and telephone signaling |
| Hardware configurations | DIN-rail and board-level layouts |

## Product Portfolio

| Product configuration | POTS channels | Additional I/O |
| --- | ---: | --- |
| Single-channel POTS | 1 | No |
| Single-channel POTS + I/O | 1 | Yes |
| Two-channel POTS | 2 | No |
| Two-channel POTS + I/O | 2 | Yes |
| Four-channel POTS | 4 | No |
| Four-channel POTS + I/O | 4 | Yes |

The platform supports six channel/feature configurations. FXO-to-FXS pairing supports telephone extension over fiber, while FXS-to-FXS pairing supports direct hotline communication.

The additional I/O type, channel count, and physical layout are product-specific.

## FXO-to-FXS Device Architecture

- **FXO (Foreign Exchange Office):** Connects to an analog telephone line or an FXS port provided by a telephone system.
- **FXS (Foreign Exchange Station):** Provides an analog telephone interface to telephone equipment.
- **Telephone codec:** Converts telephone audio between analog signals and digital codec data.
- **Cyclone IV FPGA:** Handles codec interfacing, telephone signaling, and optical serial transport.
- **1×9 optical transceiver:** Provides the fiber optic communication interface between paired devices.

```text
 Telephone Line / PBX                          Analog Telephone(s)
          |                                              |
+---------v----------------------+    +------------------v--------+
| FXO Device                     |    | FXS Device                |
|                                |    |                           |
| FXO Interface + Codec          |    | FXS Interface + Codec     |
|           |                    |    |           |               |
| Cyclone IV FPGA                |    | Cyclone IV FPGA           |
|           |                    |    |           |               |
| 1x9 Optical Transceiver        |    | 1x9 Optical Transceiver    |
+------------+-------------------+    +-----------+---------------+
             |                                    |
             +====== Optical Fiber Link ==========+
                  Bidirectional Codec Data
                    + Telephone Signaling
                      Bit Synchronization
```

The architecture supports complementary FXO and FXS devices configured for the required number of telephone channels.

## FXS-to-FXS Hotline Mode

The platform also supports a hotline configuration using two FXS endpoints connected over fiber. Each FXS device supplies the telephone interface for its local analog telephone, allowing direct point-to-point telephone communication without an external FXO telephone line or PBX.

```text
 Analog Telephone A                        Analog Telephone B
          |                                          |
+---------+---------------+          +---------------+---------+
| FXS Device A            |          | FXS Device B            |
| Telephone Interface     |          | Telephone Interface     |
| Codec + Cyclone IV FPGA |          | Codec + Cyclone IV FPGA |
| 1x9 Optical Transceiver |          | 1x9 Optical Transceiver |
+------------+------------+          +------------+------------+
             |                                    |
             +====== Optical Fiber Link ==========+
               Bidirectional Codec Data + Signaling
                    FXS-to-FXS Hotline Mode
```

The FPGA-based link carries bidirectional codec data and hotline-related telephone signaling. The exact call initiation and ringing behavior is implementation-specific.

## Codec Data and Telephone Signaling

The optical link transports two categories of telephone information:

1. **Digital codec data** — digitized telephone audio transmitted between the FXO and FXS endpoints.
2. **Telephone signaling** — control and status information needed to extend telephone service across the link.

Typical POTS signaling functions include loop/hook state and ringing-related information. The exact supported signaling functions depend on the individual product implementation.

```text
Telephone Codec Data --------+
                             |
Telephone Signaling ---------+--> FPGA TX Logic
                             |          |
Additional I/O (if supported)+          v
                                Optical Serial Link
                                        |
                                        v
                                  FPGA RX Logic
                                        |
                              Codec Data / Signaling
```

The diagram illustrates the logical data categories. The exact serial frame format, encoding, and timing are defined by the corresponding FPGA design.

## Bit-Synchronized Fiber Optic Communication

The design uses FPGA-based bit synchronization to recover the timing of the incoming optical serial data and align the receiver's sampling with the transmitted bit stream.

The synchronization mechanism supports the reliable exchange of codec data and telephone signaling between FXO and FXS devices. Transmit and receive paths operate over the 1×9 optical interface.

This is a bit-synchronized optical serial communication design; it is not described here as Ethernet-based transport.

## Hardware Layout Options

The product family includes two hardware layout categories:

- **DIN-rail configuration:** Industrial installation-oriented device format.
- **Board-level configuration:** Board-oriented implementation for hardware integration.

Available channel counts and I/O combinations are described in the product portfolio above. The exact mechanical dimensions and layout-to-product mapping should be obtained from the corresponding hardware documentation.

## FPGA Development Environment

| Item | Development platform |
| --- | --- |
| FPGA | Altera Cyclone IV |
| FPGA design software | Quartus II 11.0 |
| Hardware description language | Verilog |
| Design scope | Codec interfacing, telephone signaling, bit synchronization, optical TX/RX, and product variants |

Use the original Quartus II 11.0 project configuration, target FPGA part number, pin assignments, and constraints for the appropriate hardware design. No FPGA compilation or timing verification results are asserted in this README.

## Repository Structure

The following directories are present on the repository's `main` branch:

| Directory | Description |
| --- | --- |
| [Datasheet&PI](Datasheet%26PI/) | Datasheet and PI reference folder |
| [Development](Development/) | FPGA development projects |
| [POTS_REF](POTS_REF/) | POTS reference material |
| [Verilog(重点参考)](Verilog%28%E9%87%8D%E7%82%B9%E5%8F%82%E8%80%83%29/) | Verilog reference designs |

Folder names are preserved from the original repository. Descriptions are based on the directory names and do not represent an exhaustive audit of their contents.

## Engineering Scope

- Cyclone IV FPGA design and Quartus II project development.
- One-, two-, and four-channel POTS product configurations.
- FXO and FXS telephone interface integration.
- FXO-to-FXS extension and FXS-to-FXS hotline support.
- Telephone codec data acquisition and playback interfacing.
- Telephone signaling transport and handling.
- FPGA-based serial transmit and receive logic.
- Bit synchronization for optical communication.
- Integration of optional I/O and multiple hardware layouts.
- FPGA and hardware integration for fiber optic telecommunications products.

## Applications

- Analog telephone extension over optical fiber
- Industrial and utility telecommunications
- FXO-to-FXS remote telephone connectivity
- FXS-to-FXS point-to-point hotline communication
- Multi-channel POTS signal transport
- Telephone and auxiliary I/O extension

## Source Repository

[RLH_POTS_FPGA](https://github.com/frankyang1208/RLH_POTS_FPGA)
