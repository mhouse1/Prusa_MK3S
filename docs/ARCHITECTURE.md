# Architecture

| Status | Date       | Project Version |
|--------|------------|-----------------|
| Draft  | 2026-08-28 | 0.0.1           |

## Purpose

This project documents and supports a PETG-focused Prusa MK3S print-farm
workflow. The architecture separates the current slicer profile and operator
process from the future custom-firmware work needed to address thermal-model
anomalies.

## Current System

The current print path is:

1. The operator selects the custom PETG profile in
	[`source/Standard_PETG_MK3S.3mf`](../source/Standard_PETG_MK3S.3mf).
2. The printer heats the bed using the farm-specific, slightly cooler setting
	and runs a priming line with an initial blob to clean the nozzle tip.
3. The buzzer plays the Mario end-of-round theme before printing, giving the
	operator time to inspect or spatula the nozzle during priming.
4. The print runs without a perimeter ring, avoiding a loose ring being left on
	the build plate for a later job.
5. The extruder motor is disabled after completion so filament can be swapped
	directly and unused motor power is not consumed.

The test artifact used to compare print quality is
[`source/Overhang Test.stl`](../source/Overhang%20Test.stl). The resulting
comparisons are recorded in
[`ADR 001`](adr/001-print-farm-petg-custom-settings.md).

## Architecture Boundaries

| Area | Current responsibility | Reference |
|------|------------------------|-----------|
| Slicer profile | PETG temperatures, start sequence, buzzer, and end-of-print motor state | [`Standard_PETG_MK3S.3mf`](../source/Standard_PETG_MK3S.3mf) |
| Printer firmware | Motion, heating, thermal protection, and hardware control | Upstream Prusa firmware |
| Operator workflow | Respond to the buzzer and optionally clean the nozzle during priming | [`ADR 001`](adr/001-print-farm-petg-custom-settings.md) |
| Quality evidence | Overhang test geometry and comparison photos | [`Overhang Test.stl`](../source/Overhang%20Test.stl) and [`ADR 001`](adr/001-print-farm-petg-custom-settings.md) |

The slicer profile does not replace firmware thermal protection. Firmware
behavior remains an independent safety boundary.

## Future Firmware Boundary

The future custom-firmware initiative is tracked in
[`Roadmap 001`](roadmap/001-custom-firmware-thermal-anomaly.md) and informed by
the upstream
[`Prusa-Firmware ADR 002`](../../Prusa-Firmware/docs/adr/002-fw3.14-thermal-anomaly.md).
It is expected to branch from upstream `v3.14.1`, retain the thermal model,
and use measured, compile-time parameters for the installed hotend. A
model-disabled build is only a tested fallback if calibration cannot resolve
the anomaly without compromising the intended workflow.

Until the required calibration data and safety tests exist, the firmware
initiative remains outside the deployed architecture. No firmware change is
implied by the current PETG profile or by this overview.
