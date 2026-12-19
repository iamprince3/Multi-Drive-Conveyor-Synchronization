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

## Scope

The controller runs on a local software runtime with simulated material, drives and sensors. No physical commissioning or safety validation is claimed. The showcase does not distribute the native CODESYS project, original source, device credentials, or private development materials. Operator-button overlap, missing standalone status lamps, and duplicate or zero product labels are recorded limitations, not retouched away.

Presentation reference: [Freefall](https://github.com/walidboulanouar/freefall). All conveyor evidence, copy and diagrams belong to this project; no Freefall assets are included.
\n