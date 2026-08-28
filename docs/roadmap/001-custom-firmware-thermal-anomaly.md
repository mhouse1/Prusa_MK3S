# Roadmap 001 — Custom Firmware for Thermal Anomaly Handling

| Status   | Date       | Project Version |
|----------|------------|-----------------|
| Draft    | 2026-08-28 | 0.0.1           |

## Context

The upstream firmware investigation in
[`Prusa-Firmware/docs/adr/002-fw3.14-thermal-anomaly.md`](../../../Prusa-Firmware/docs/adr/002-fw3.14-thermal-anomaly.md)
found that firmware 3.14.1's thermal model can report false anomalies when its
parameters do not match the installed hotend or operating environment. The
investigation also found that the thermal model detects a heater or heatblock
decoupling fault that classic runaway protection cannot detect, so disabling it
should not be the default response.

The upstream ADR therefore recommends branching from `v3.14.1`, retaining the
thermal model, calibrating it against the actual hardware, and baking fitted
parameters into a project-owned compile-time header. Runtime settings are not
considered sufficient because a factory reset or invalid calibration can
silently restore the default model. Removing the model remains a documented,
tested fallback only when a fitted model cannot distinguish normal operation
from a genuine fault.

## Future Intention

Create and maintain custom Prusa MK3S firmware that addresses the thermal
anomaly issue while preserving as much thermal protection as the hardware and
measurements support.

The future firmware work is expected to:

- start from upstream `v3.14.1`;
- collect thermal-model autotune results and anomaly residual data from the
  target hotend and enclosure conditions;
- add project-owned thermal-model parameter headers selected by the affected
  printer variant;
- widen model thresholds only when measured normal-operation data justifies it;
- provide an explicit, tested model-disabled build as a fallback rather than
  relying on a non-persistent runtime command; and
- identify the resulting build clearly as a project firmware variant.

## Scope and Constraints

This roadmap item is intentionally future-facing. No firmware fork, parameter
header, or safety change is authorized by this entry alone. Work must begin with
a physical inspection and calibration of the affected printer, and must record
the measured model parameters, anomaly events, and build resource usage.

The custom firmware must not mask a genuine heater, thermistor, wiring, or
assembly fault. Any change that weakens or bypasses thermal protection requires
repeatable testing of normal heating, first-layer calibration, runaway behavior,
and heater or sensor disconnect scenarios before deployment.

## Prerequisites

1. Confirm the affected printer hardware, hotend variant, enclosure conditions,
   and upstream firmware baseline.
2. Complete the physical inspection and thermal-model autotune described by the
   referenced firmware ADR.
3. Capture the `TM: error` distribution during the operation that triggers the
   anomaly.
4. Establish a build and test procedure for stock 3.14.1, fitted custom
   parameters, and the model-disabled fallback.

## Success Criteria

- The target printer completes its normal calibration and print-start workflow
  without false thermal anomaly reports.
- A genuine thermal fault still produces the expected protective shutdown.
- Custom parameters survive factory-reset and invalid-calibration paths because
  they are compiled into the selected variant.
- The firmware build identifies itself as a project variant and records the
  hardware and parameter set used.
- Flash, RAM, and test results are recorded before the firmware is adopted for
  farm use.

## Risks

Incorrectly fitted or widened parameters could delay detection of a real
thermal fault. A model-disabled build would remove decoupling protection and is
therefore a last resort, requiring explicit documentation, testing, and
operator acceptance before use.
