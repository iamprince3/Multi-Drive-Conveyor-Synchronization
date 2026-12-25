# Native object documentation

The previously published object-tree attachment contained an empty code block. The following inventory is backed by the stored exports, original technical report and engineering evidence; it is **not** a fresh complete IDE tree traversal.

| Evidence-backed application object | Role |
| --- | --- |
| PLC_PRG | Cyclic controller sequence |
| PRG_Permissive | Original PLCopen Ladder XML |
| FB_StartStop, FB_FaultLatch | Command and fault logic |
| FB_VirtualDrive, FB_ProductFlow | Virtual drives and material accounting |
| GVL_Line, GVL_Conveyor | Global operator commands and process values |
| VISU_Main | Native operator interface documented in report/gallery |
| ALM_System | Documented native system fault alarm |
| MainTask | Nominal cyclic-task design |
| TRACE_System / TRACE_ConveyorSpeed | Diagnostic objects described in prior documentation |

Exact full project hierarchy and all vendor-generated objects are available by opening the native `.project` in the CODESYS IDE. Refer to the [original source manifest](Source_Manifest.md), [original technical report](Multi_Drive_Conveyor_Synchronization_Technical_Report.pdf), and [acceptance evidence](../Testing/Acceptance_Test_Results.md). External OPC UA capability is documented as endpoint discovery only; no authenticated live reads or historian operation are claimed.
