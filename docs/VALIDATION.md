# Verification record

Results below come from review of development captures and the documented CODESYS workflow. No new PLC execution or hardware tests were performed for this publication.

| ID | Check | Result |
|---|---|---|
| V01 | Compile status | Observed: 0 errors / 0 warnings in the supplied build status capture. |
| V02 | Steady operating point | Observed: state 40, fault code 0, 0.60 / 0.75 / 0.90 m/s at base 0.60 m/s. |
| V03 | Simulated C2 jam | Observed in IDE: state 90, code 2, fault drive 2, permit and running off, all speeds zero. |
| V04 | Fault in local SoftPLC | Observed: state 90, code 2 and all speeds zero. Drive index was 0, so this capture does not establish a C2 jam. |
| V05 | Production balance | Observed in separate snapshots: 1 = 0 + 1; 9 = 5 + 4; 11 = 8 + 3; 28 = 28 + 0. These do not establish FIFO or loss-free recovery. |
| V06 | Trace | Captured at zero actual speed while faulted, with 0.60 m/s base reference. No timing/ramp validation. |
| V07 | SoftPLC and standalone HMI | Running state and counter updates are visible. Demo mode, control overlap, ID display and missing lamp limitations are retained. |
| V08 | OPC UA | Local endpoint discovery documented; authenticated read-only session, reconnect behavior, historian and external dashboard not verified. |
| V09 | Full line acceptance | Open: start/stop state timing, drain with WIP, rejected reset with active fault, recovery, and FIFO correctness. |

The reference values at base 0.40 m/s (0.40 / 0.50 / 0.60) and 0.80 m/s (0.80 / 1.00 / 1.20) are calculated design targets, not measured results.
