![Multi-Drive Conveyor Synchronization, an industrial automation case study by Prince Kumar](assets/showcase-banner.png)

<p align="center">
  <a href="assets/conveyor-case-study.mp4"><strong>Watch the 34-second case study</strong></a> ·
  <a href="docs/Conveyor_Engineering_Report.pdf"><strong>Read the 28-page report</strong></a> ·
  <a href="docs/GALLERY.md"><strong>Browse genuine screenshots</strong></a>
</p>

<p align="center">
  <code>CODESYS V3.5</code> · <code>Ladder Logic</code> · <code>Structured Text</code> · <code>TargetVisu</code>
</p>

# Multi-Drive Conveyor Synchronization

**Start downstream, feed last, and show the operator what stopped the line.** A CODESYS case study by Prince Kumar on coordinating three virtual conveyors, tracking products, and diagnosing a simulated drive jam.

[![Annotated video preview: genuine standalone HMI running at the nominal operating point](assets/video-poster.png)](assets/conveyor-case-study.mp4)

[Native CODESYS project](CODESYS_Project/Multi_Drive_Conveyor_Synchronization.project) · [Original report](Documentation/Multi_Drive_Conveyor_Synchronization_Technical_Report.pdf) · [Acceptance results](Testing/Acceptance_Test_Results.md)

[Browse original Structured Text exports](Source_Code/Structured_Text) · [Source and restore manifest](Documentation/Source_Manifest.md)

## See it work

![Two genuine TargetVisu snapshots: one product initially, then four products in process](assets/targetvisu-snapshots.gif)

The loop switches between two real TargetVisu captures. In the later frame, **9 entered = 5 completed + 4 in process**, at **0.60 / 0.75 / 0.90 m/s**. The [annotated MP4](assets/conveyor-case-study.mp4) combines real screenshots with explanatory graphics; it is not continuous PLC footage.

## How it works

![Architecture: operator HMI, PLC control and virtual conveyors](assets/architecture.png)

1. **Start downstream first.** The design commands C3 → C2 → C1 and waits for readiness between stages. The reported running screenshot shows the resulting steady state; the complete startup timing remains unverified.
2. **Synchronize at a fixed ratio.** C1, C2 and C3 use 1.00×, 1.25× and 1.50× of base speed.
3. **Drain on a normal stop.** The state design inhibits feed and waits for work in process to clear before stopping C1 → C2 → C3. The full drain trace is still an acceptance test.
4. **Latch a jam and stop movement.** In the C2 simulation capture, the program shows state 90, fault code 2, fault drive 2, all three speeds at zero, and a visible alarm.

[Watch the animated state diagram](assets/sequence-illustration.gif) · [See the genuine C2 fault capture](assets/jam-c2.png)

## Results

| Check | Evidence | Outcome |
|---|---|---|
| Nominal speed | CODESYS variable monitor and HMI | 0.60 / 0.75 / 0.90 m/s at 0.60 m/s base |
| Simulated C2 jam | Native fault screen and alarm | State 90, code 2, drive 2, all speeds 0.00 m/s |
| Product accounting | Before/after HMI captures | 1 = 0 + 1 and 9 = 5 + 4; FIFO order not established |
| Local controller | Runtime status and TargetVisu | Running and fault states captured on Windows SoftPLC |
| External communications | Recorded Python discovery | Endpoint discovered; authenticated live tag reads not demonstrated |

## Development record

The sequence in the [28-page engineering report](docs/Conveyor_Engineering_Report.pdf) follows the work from requirements and template reuse through drive logic, product flow, HMI, alarms, traces and local runtime testing. Each section explains the design decision and separates the planned behavior from the recorded outcome.

| Where to look | What's there |
|---|---|
| [Engineering report](docs/Conveyor_Engineering_Report.pdf) | Full design-to-validation narrative and linked contents |
| [Screenshot gallery](docs/GALLERY.md) | Eleven genuine captures with figure-specific captions |
| [Validation record](docs/VALIDATION.md) | Observed outcomes, calculated targets and remaining checks |
| [Media notes](docs/MEDIA.md) | Shot list, provenance and distinction between recordings and diagrams |

## Open the original CODESYS project

[Download the native project](CODESYS_Project/Multi_Drive_Conveyor_Synchronization.project) · [Original technical report (13 pages)](Documentation/Multi_Drive_Conveyor_Synchronization_Technical_Report.pdf)

1. Install CODESYS V3.5 SP22 Patch 5 and any device/visualization packages requested by the IDE.
2. Open the native project and build it. Use **Simulation** for an isolated test, or a deliberately configured local Windows SoftPLC for the standalone visualization. Do not download to a physical controller.
3. Open the native HMI. Start from idle, check drive readiness and speed ratios, then compare a simulated C2 jam with the acceptance record. A simulated E-stop or jam is not a safety function.

| Native object | Purpose |
| --- | --- |
| PLC_PRG, PRG_Permissive | Scan sequence and Ladder permissives |
| FB_StartStop, FB_FaultLatch | Common command and fault handling |
| GVL_Line, GVL_Conveyor | Operator commands, status, references and drive diagnostics |
| FB_VirtualDrive, FB_ProductFlow | Virtual drive response and simulated material accounting |
| VISU_Main, ALM_System | Operator HMI and native fault alarm |
| TRACE_System, TRACE_ConveyorSpeed | Designed diagnostic state/speed monitoring |

For base speed **v**, the references are **v / 1.25v / 1.50v** for C1/C2/C3 respectively. At **v = 0.60 m/s**, the three recorded speeds were 0.60, 0.75 and 0.90 m/s. Snapshot material balance is **entered = completed + WIP**; it does not prove FIFO order. The mismatch watchdog was designed at >0.15 m/s for nominally 2 s; its timing was not independently measured.

This pattern is useful for training and testing conveyor start order, downstream readiness, controlled drain and jam diagnosis. Next acceptance steps: timed start/stop traces, nonzero-WIP drain, verified FIFO, and a separately authenticated read-only OPC UA session. Endpoint discovery does not establish live external SCADA integration or continuous historical logging.

**Author:** Prince Kumar · B.Tech Electrical Engineering · Sandip University, Nashik, Maharashtra, India · Academic year 2026–2027.



## Scope

The controller runs on a local software runtime with simulated material, drives and sensors. No physical commissioning or safety validation is claimed. The original native project and reviewed textual exports are included. Device credentials, generated runtime data and private development materials are not distributed. Operator-button overlap, missing standalone status lamps, and duplicate or zero product labels are recorded limitations, not retouched away.

Presentation reference: [Freefall](https://github.com/walidboulanouar/freefall). All conveyor evidence, copy and diagrams belong to this project; no Freefall assets are included.

## Restore integrity and licensing

- [Verified native restore instructions](Documentation/Restore_Verification.md)
- [SHA-256 file manifest](SHA256SUMS.txt)
- [MIT license](LICENSE) for original application software, subject to the [licensing scope](LICENSE-SCOPE.md).

The native project and evidence are preserved, not replaced by a reconstructed demo. Review the restore-verification notes for checks performed and remaining limits. The project is a virtual CODESYS simulation, not a commissioned or safety-certified industrial control system.

## Technical report and new-PC SOP (v1.0)

[Technical report & SOP (PDF)](Documentation/SOP_v1.0/Multi-Drive-Conveyor-Synchronization_Technical_Report_and_SOP_v1.0.pdf) · [GitHub-readable SOP and Mermaid flowchart](Documentation/SOP_v1.0/Multi-Drive-Conveyor-Synchronization_Technical_Report_and_SOP_v1.0.md) · [Supplement SHA-256 checksums](Documentation/SOP_v1.0/SHA256SUMS.txt).

The revised documentation uses recorded repository evidence, distinguishes historical and native/browser simulation results, and does not claim a fresh runtime or physical deployment. Existing engineering reports and restore artifacts remain unchanged.


## Professional engineering portfolio

- [Professional report (PDF)](Documentation/Professional_Portfolio/Professional_Report.pdf) — engineering problem, architecture, implementation, calculations, documented simulation and evidence.
- [Professional presentation (PowerPoint)](Documentation/Professional_Portfolio/Professional_Presentation.pptx) — editable slides with native fade transitions.
- [Professional portfolio SHA-256 checksums](Documentation/Professional_Portfolio/SHA256SUMS.txt).

The files reproduce recorded project evidence; conceptual figures and unverified cases remain explicitly distinguished. Original project source, historical technical reports and SOP remain unchanged.


## Reproduction reference index

CODESYS restore with isolated simulator; startup/drain/restart acceptance gaps as documented.

- Tracked visual or source artifact: [assets/hmi-early.png](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/cfac809274c5352f0bce316f1a5ac919bab4fe30/assets/hmi-early.png)
- Tracked visual or source artifact: [assets/hmi-running.png](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/cfac809274c5352f0bce316f1a5ac919bab4fe30/assets/hmi-running.png)
- Tracked visual or source artifact: [assets/simulation-hmi.png](https://github.com/iamprince3/Multi-Drive-Conveyor-Synchronization/blob/cfac809274c5352f0bce316f1a5ac919bab4fe30/assets/simulation-hmi.png)
