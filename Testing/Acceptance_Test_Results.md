# Acceptance test record · Day 01

| Scenario | Observed / scope | Status |
| --- | --- | --- |
| Offline CODESYS build | Original native binary previously rebuilt from a fresh backup checkout in SP22 Patch 5: 0 errors/warnings | Verified offline |
| Nominal ratio | 0.60 / 0.75 / 0.90 m/s at a 0.60 m/s base | Observed |
| IDE C2 jam | State 90, code 2, drive 2, all speeds zero and fault alarm present | Observed |
| Local Windows SoftPLC | HMI running/fault snapshots captured; fault-drive index was 0 in standalone capture | Observed, not proof of C2 jam on SoftPLC |
| Product accounting | 9 entered = 5 completed + 4 WIP in one snapshot | Observed; FIFO not verified |
| Speed trace | Faulted actual speeds at zero with base reference present | Observed; transition timing not verified |
| OPC UA | Local endpoint discovery only | Authentication, live external reads, historian not verified |
| Startup / drain / restart | Specified but complete timing, nonzero-WIP drain and fault recovery not independently recorded | Open |

[Full validation record](../docs/VALIDATION.md) · [Screenshot gallery](../docs/GALLERY.md)
