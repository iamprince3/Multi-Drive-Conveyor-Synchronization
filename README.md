# Multi-Drive Conveyor Synchronization

**PLC + native HMI | Software-only engineering prototype**  
Developed by **Prince Kumar** · CODESYS V3.5 SP22 Patch 5 · December 2026

How do you start three conveyors without feeding material into an unready downstream belt, and what should happen when the middle belt jams? This project models both cases in a virtual three-zone line, with simulated drives and products controlled by a CODESYS PLC application.

[Engineering report](docs/Conveyor_Engineering_Report.pdf) · [Acceptance evidence](docs/VALIDATION.md) · [Screenshot gallery](docs/GALLERY.md)

![Genuine standalone TargetVisu capture at state 40 with four products in process](assets/hmi-running.png)

## Architecture

`Native HMI ↔ PLC controller (Ladder Logic + Structured Text) ↔ virtual drives + product tracking`

The controller ran in CODESYS IDE simulation and on a local CODESYS Control Win V3 x64 SoftPLC. The latter runs real PLC software, but the drives, products, and sensors remain simulated. Python was used to discover a local OPC UA endpoint; authenticated live tag reads were not demonstrated.

| Function | Design | Evidence |
|---|---|---|
| Start sequencing | Start C3 → C2 → C1, waiting on readiness | Running end state observed; full timing trace not captured |
| Speed synchronization | At base speed *v*: C1 = *v*, C2 = 1.25*v*, C3 = 1.50*v* | 0.60 / 0.75 / 0.90 m/s observed |
| Normal stop | Inhibit feed, drain WIP, then stop C1 → C2 → C3 | Design documented; full drain and stop trace pending |
| Fault containment | Detect a simulated speed mismatch, latch a fault, remove drive commands | C2 jam capture: state 90, code 2, drive 2, all speeds 0.00 m/s, active alarm |
| Product accounting | Entered = completed + WIP | Standalone snapshot: 9 = 5 + 4; FIFO order not established |
| Supervisory link | Discover local OPC UA endpoint | Discovery observed; no authenticated SCADA dashboard, historian, or secure live tag-read evidence |

## Animated evidence

![Two genuine TargetVisu screenshots, early and later, shown as a loop](assets/targetvisu-snapshots.gif)

The GIF alternates two actual captures; it is **not a continuous screen recording**. The [animated sequence diagram](assets/sequence-illustration.gif) explains the design and is not timing evidence.

## Scope and limitations

- Demo runtime and software plant only. No physical PLC, motors, VFDs, wiring, or industrial commissioning.
- Simulated E-stop and jam controls are not safety functions. No safety certification is claimed.
- Known HMI issues: overlapping buttons, duplicate/zero product labels, and missing lamps in standalone mode.
- No original CODESYS files, source exports, device configuration, private chat, or credentials are included. This public repository is a documentation and evidence showcase, not a runnable project distribution.
