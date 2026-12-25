# Restore and integrity verification

The original native CODESYS file is included as [`Multi_Drive_Conveyor_Synchronization.project`](../CODESYS_Project/Multi_Drive_Conveyor_Synchronization.project). Download the repository (rather than only a screenshot or report) to restore it.

## Published file identity

- Native file size: 403,376 bytes
- SHA-256: `6925396d5a17b3b008e86a2ddd954cca5b993df45bd3c2c3ddebec583f1a4d96`
- The [checksum manifest](../SHA256SUMS.txt) covers the native project, all original IEC 61131-3 source exports, all PDFs and visual/media evidence.

From a new checkout, verify all listed files in Windows PowerShell:

```powershell
Get-Content .\SHA256SUMS.txt | ForEach-Object {
    $entry = $_ -split '  ', 2
    if ((Get-FileHash -Algorithm SHA256 -LiteralPath $entry[1]).Hash.ToLowerInvariant() -ne $entry[0]) {
        throw "Checksum mismatch: $($entry[1])"
    }
}
"All listed file checksums matched"
```

## Restore instructions

1. Clone this repository or use GitHub **Code > Download ZIP**. Extract into a new working folder.
2. Install CODESYS V3.5 SP22 Patch 5 from the authorized vendor distribution. Install any device/visualization libraries requested by the project through the standard CODESYS package manager.
3. In CODESYS, open `CODESYS_Project/Multi_Drive_Conveyor_Synchronization.project`. The source exports are inspectable artifacts, not an independent complete build.
4. Build and use isolated **Simulation** mode. Do not select a physical target controller or connect to plant equipment.
5. Open the native visualization and refer to the [acceptance record](../Testing/Acceptance_Test_Results.md) for recorded outcomes and untested cases.

## Evidence verified during the repository audit

- Native file bytes match the published Source Manifest and the original saved local Windows project.
- The original 13-page technical report was byte-identical to the saved local PDF; its 28-page engineering-report companion also opens.
- Twelve original Structured Text files and one PLCopen Ladder XML export are present; the XML parses.
- All 17 image/GIF assets open. The screenshot gallery identifies 11 genuine captures, while diagrams, preview imagery and animations are clearly described as explanatory media. No new screenshot is represented as a live test.

All relative Markdown references were checked for existence. No new CODESYS runtime test was performed during this repository update.

## Limitations

The saved 403,376-byte native project previously rebuilt from a fresh backup checkout with zero errors/warnings, as recorded in the acceptance record. This publication audit did not re-run that IDE build, runtime, trace or physical testing. No separate `.projectarchive` was located. The local SCADA environment contains no additional reviewed project communication source, so only the evidence-backed OPC UA discovery claim is retained.

See [licensing scope](../LICENSE-SCOPE.md) and the [MIT license](../LICENSE). A software simulation is not industrial commissioning or safety validation.
