# Multi-Drive Conveyor Synchronization
**Technical Report & SOP — v1.0**
Prince Kumar, Sandip University, Nashik. 27 December 2026.
Source revision: `5e7a2315334cd7fed70f5a62b1baaeb767446aad`
> **Safety:** software-only isolated simulation; no physical PLC or certified protection.

## 1. Cover and metadata
[Multi-Drive-Conveyor-Synchronization](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization) | [LinkedIn](https://www.linkedin.com/in/prince-kumar782/)

## 2. Executive summary
Coordinate three virtual conveyor drives in downstream-first order, enforce speed ratio, diagnose jams and account for products.
Native control combines master command and permissive logic, drive models, product accounting, alarm latch and operator visualization.
| Metric | Recorded evidence |
|---|---|
| Steady speed | 0.60 / 0.75 / 0.90 m/s |
| Observed C2 jam | State 90, code 2, fault drive 2; all speeds zero |
| Product snapshot | 9 entered = 5 completed + 4 WIP |
| Evidence | Local Windows SoftPLC and TargetVisu captures; authenticated OPC UA read not proved |

## 3. PC prerequisites
CODESYS V3.5 SP22 Patch 5; matching device, standard library and native Visualization; historically local Windows SoftPLC, isolated simulation for this SOP
CODESYS_Project/Multi_Drive_Conveyor_Synchronization.project; exact original and reviewed textual exports; fresh runtime restore not verified.
No physical GSD/EDS or IP mapping; isolated virtual target.

## 4. System architecture and modeled BOM
```text
CODESYS Development System ↔ isolated local simulation target
Native program ↔ native HMI / modeled I/O
Physical partner addresses and plant IPs: not applicable.
```
| Component | Specification | Qty |
|---|---|---|
| Virtual drives | C1/C2/C3; 1.0/1.25/1.5 speed ratio | 3 |
| Virtual product-flow model | Entry / completion / WIP | 1 |
| Artificial jam inputs | One per drive | 3 |
| VISU_Main | Status, commands, fault table | 1 |

## 5. I/O and tags
Actual selected symbolic variables; no physical addresses.
| Address | Tag | Type | Initial value |
|---|---|---|---|
| Symbolic | GVL_Line.xStart | BOOL | FALSE |
| Symbolic | GVL_Line.xStop | BOOL | FALSE |
| Symbolic | GVL_Line.xReset | BOOL | FALSE |
| Symbolic | GVL_Line.xEStopSim | BOOL | FALSE |
| Symbolic | GVL_Line.xAutoMode | BOOL | TRUE |
| Symbolic | GVL_Line.xSimFault | BOOL | FALSE |
| Symbolic | GVL_Line.xPermit | BOOL | FALSE |
| Symbolic | GVL_Line.iFaultCode | INT | 0 |
| Symbolic | GVL_Line.iState | INT | 0 |
| Symbolic | GVL_Line.xAckAlarm | BOOL | FALSE |
| Symbolic | GVL_Conveyor.rBaseSpeed | REAL | 0.60 |
| Symbolic | GVL_Conveyor.aCmd | ARRAY[1..3] OF BOOL | Not specified |
| Symbolic | GVL_Conveyor.aJam | ARRAY[1..3] OF BOOL | Not specified |
| Symbolic | GVL_Conveyor.aRef | ARRAY[1..3] OF REAL | Not specified |
| Symbolic | GVL_Conveyor.aSpeed | ARRAY[1..3] OF REAL | Not specified |
| Symbolic | GVL_Conveyor.aReady | ARRAY[1..3] OF BOOL | Not specified |
| Symbolic | GVL_Conveyor.iFaultDrive | INT | 0 |
| Symbolic | GVL_Conveyor.xAutoFeed | BOOL | TRUE |

## 6. Control philosophy
- Automatic startup: C3 → C2 → C1, wait readiness.
- Normal stop: inhibit feed and drain before upstream-to-downstream stop. Full nonzero WIP drain trace unverified.
- Fault or simulated jam: latch and stop, then qualified recovery.
```mermaid
flowchart TD
  S1["Initialize and establish master permit"] --> S2
  S2["Start downstream C3, then C2, then C1"] --> S3
  S3["Apply references at base ratio"] --> S4
  S4["Track admitted and completed virtual products"] --> S5
  S5["Normal stop: inhibit feed and drain WIP"] --> S6
  S6["C2 jam: latch fault and zero speed commands"]
```
At base v = 0.60 m/s: C1 = v = 0.60; C2 = 1.25v = 0.75; C3 = 1.50v = 0.90. Snapshot conservation: entered = completed + WIP, demonstrated as 9 = 5 + 4. Mismatch watchdog designed >0.15 m/s for nominal 2 s; timing not independently measured.

## 7. PLC program structure
- PLC_PRG, PRG_Permissive; FB_StartStop / FB_FaultLatch.
- FB_VirtualDrive models virtual response; FB_ProductFlow tracks material.
- GVL_Line / GVL_Conveyor; VISU_Main, ALM_System, TRACE_System and TRACE_ConveyorSpeed.

## 8. Key logic
Actual excerpt:
```text
// Detect start command rising edge

rtStart(CLK := xStart);


// Stop and fault conditions have priority

IF xStop OR NOT xPermit OR xReset THEN

    xRunRequest := FALSE;

ELSIF rtStart.Q THEN

    xRunRequest := TRUE;

```
[Original source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/Source_Code/Structured_Text/FB_StartStop.implementation.st)

## 9. Safety and alarms
| Code | Trigger | Response | Recovery |
|---|---|---|---|
| 2 | Injected C2 simulation jam | State 90, all speeds zero, drive 2 | Clear artificial jam, stop, reset after cause gone |
| Mismatch | Designed reference error >0.15 m/s nominal 2 s | Potential fault; timed result unverified | Check speed model; capture actual trace |
| Sim emergency | GVL_Line.xEStopSim | Simulation-only stop behavior | Clear simulation input; no certified safety claim |

## 10. New PC execution SOP
1. Open original native project in copy; install matching packages.
2. Build, verify isolated Simulation mode, login/start virtual target.
3. Open VISU_Main, start from idle, observe C3→C2→C1 readiness and speed ratio.
4. Inject simulated C2 jam; confirm state 90, fault drive 2, zero speed; clear cause and reset.
5. Capture nonzero-WIP normal drain and FIFO if tested; log out. No external network endpoint needed.

## 11. Troubleshooting
| Issue | Handling |
|---|---|
| Drive ready timeout | Inspect command and independent virtual feedback; full startup timing unverified. |
| OPC UA endpoint discovered | Not authenticated live tag read. No production network configuration required. |
| HMI overlaps / duplicate labels | Known original limits; do not hide or claim fixed without new evidence. |

## 12. HMI evidence and conclusion
Historical softPLC snapshots, not full timed start/drain/FIFO verification. No physical conveyor, certified interlocks, authenticated live OPC UA, or operations deployment.

### Functional test evidence
Complete supplied acceptance table; open tests and limited observations retained.
| Test | Expected | Observed | Status |
|---|---|---|---|
| Offline CODESYS build | Scenario named in source record | Original native binary previously rebuilt from a fresh backup checkout in SP22 Patch 5: 0 errors/warnings | Verified offline |
| Nominal ratio | Scenario named in source record | 0.60 / 0.75 / 0.90 m/s at a 0.60 m/s base | Observed |
| IDE C2 jam | Scenario named in source record | State 90, code 2, drive 2, all speeds zero and fault alarm present | Observed |
| Local Windows SoftPLC | Scenario named in source record | HMI running/fault snapshots captured; fault-drive index was 0 in standalone capture | Observed, not proof of C2 jam on SoftPLC |
| Product accounting | Scenario named in source record | 9 entered = 5 completed + 4 WIP in one snapshot | Observed; FIFO not verified |
| Speed trace | Scenario named in source record | Faulted actual speeds at zero with base reference present | Observed; transition timing not verified |
| OPC UA | Scenario named in source record | Local endpoint discovery only | Authentication, live external reads, historian not verified |
| Startup / drain / restart | Scenario named in source record | Specified but complete timing, nonzero-WIP drain and fault recovery not independently recorded | Open |
[Full source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/Testing/Acceptance_Test_Results.md)
![Genuine drive variable-monitor capture](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/raw/main/assets/drive-monitor.png)
Genuine drive variable-monitor capture — [source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/assets/drive-monitor.png)
![Genuine nominal HMI run](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/raw/main/assets/hmi-running.png)
Genuine nominal HMI run — [source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/assets/hmi-running.png)
![Genuine C2 fault capture](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/raw/main/assets/jam-c2.png)
Genuine C2 fault capture — [source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/assets/jam-c2.png)
![Original diagnostic evidence](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/raw/main/assets/fault-trace.png)
Original diagnostic evidence — [source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/assets/fault-trace.png)
![Genuine development capture, reviewed public crop](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/raw/main/assets/hmi-early.png)
Genuine development capture, reviewed public crop — [source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/assets/hmi-early.png)
![Genuine development capture, reviewed public crop](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/raw/main/assets/line-monitor.png)
Genuine development capture, reviewed public crop — [source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/assets/line-monitor.png)
![Genuine development capture, reviewed public crop](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/raw/main/assets/simulation-hmi.png)
Genuine development capture, reviewed public crop — [source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/assets/simulation-hmi.png)
![Genuine development capture, reviewed public crop](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/raw/main/assets/softplc-target.png)
Genuine development capture, reviewed public crop — [source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/assets/softplc-target.png)
![Genuine development capture, reviewed public crop](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/raw/main/assets/softplc-running.png)
Genuine development capture, reviewed public crop — [source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/assets/softplc-running.png)
![Genuine development capture, reviewed public crop](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/raw/main/assets/softplc-fault.png)
Genuine development capture, reviewed public crop — [source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/assets/softplc-fault.png)
![Genuine development capture, reviewed public crop](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/raw/main/assets/compile-status.png)
Genuine development capture, reviewed public crop — [source](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/assets/compile-status.png)

### Engineering source documents
- [docs/Conveyor_Engineering_Report.pdf](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/docs/Conveyor_Engineering_Report.pdf)
- [docs/GALLERY.md](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/docs/GALLERY.md)
- [docs/VALIDATION.md](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/docs/VALIDATION.md)
- [Documentation/Restore_Verification.md](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/Documentation/Restore_Verification.md)
- [Testing/Acceptance_Test_Results.md](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/main/Testing/Acceptance_Test_Results.md)
