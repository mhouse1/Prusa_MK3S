# ADR 001 — Use Custom PETG Settings for Print Farm Operation

| Status   | Date       | Project Version |
|----------|------------|-----------------|
| Draft    | 2026-08-28 | 0.0.1           |

## Context

The print farm is optimized for PETG and needs a start sequence that is safe,
repeatable, and easy for an operator to monitor. The standard factory settings
are not optimized for unattended or semi-attended farm operation:

- A ring is printed around the part. If an operator forgets to remove it, the
  ring can interfere with the next print.
- PETG tends to string and leave a blob on the nozzle tip, which can affect the
  first layer.
- There is no dedicated audible notification that a print is about to start.
- The bed temperature and energized motors use more electricity than needed for
  this farm workflow.
- Disabling the extruder motor after a print requires navigating through the
  printer settings before filament can be swapped.

The custom settings are maintained in
[`source/Standard_PETG_MK3S.3mf`](../../source/Standard_PETG_MK3S.3mf).

## Quality Comparison

The following photos document the visible quality differences between the
MK3S custom/default profile, the MK3S factory profile, and the MK4S reference
prints. The MK3S factory result is shown from several views to capture the
surface and overhang behavior; the MK4S images provide a newer-printer
reference rather than a direct apples-to-apples profile comparison.

The overhang test geometry used for the comparison is
[`source/Overhang Test.stl`](../../source/Overhang%20Test.stl).

### MK3S Custom vs Factory Profile

![MK3S custom/factory PETG print](../assets/MK3S_Custom_PETG_settings)

### MK3S Factory Profile

![MK3S factory PETG print, view 1](../assets/MK3S_factory_PETG_settings1)

![MK3S factory PETG print, view 2](../assets/MK3S_factory_PETG_settings2)

![MK3S factory PETG print, view 3](../assets/MK3S_factory_PETG_settings3)

![MK3S factory PETG print, view 4](../assets/MK3S_factory_PETG_settings4)

### MK4S Reference

![MK4S overhang test](../assets/MK4S_Overhangtest)

![MK4S overhang test, view 2](../assets/MK4S_Overhangtest1)

## Decision

Use the custom PETG profile in `source/Standard_PETG_MK3S.3mf` for the print
farm instead of the factory profile. The custom profile will:

1. Print only a priming line rather than a ring around the part.
2. Begin the priming line with a blob to wipe and clean the nozzle tip as part
   of the start sequence.
3. Play the Mario end-of-round theme through the buzzer before the print starts.
4. Use a slightly cooler bed temperature to reduce electricity consumption and
   improve print-start speed.
5. Disable the extruder motor at the end of each print so the operator can
   swap filament by tugging on it directly.

The audible notification gives the operator time to attend the printer. While
the priming line is being printed, the operator may optionally use a spatula on
the nozzle tip if additional PETG residue remains.

## Rationale

The priming line provides the required purge without leaving a removable ring
that can become part of the next print. Its initial blob makes nozzle cleaning
automatic and addresses the stringing behavior of PETG before the first layer.

The buzzer notification makes the start sequence observable without requiring
the operator to watch the printer continuously. This supports a quick manual
check and gives the operator a chance to use a spatula during priming.

The lower bed temperature reduces warm-up time and electricity use while
remaining appropriate for the farm's PETG workflow. Disabling the extruder
motor after completion makes filament changes immediate and avoids the ongoing
electricity cost of leaving motors energized and warm on unused printers.

## Consequences

### Positive

- Fewer objects are left on the build plate for the next job to encounter.
- The nozzle is purged and cleaned as part of every print start.
- Operators receive a clear audible heads-up before printing begins.
- Prints start faster and unused printers consume less electricity.
- Filament swaps require a simple tug instead of menu navigation.

### Tradeoffs

- The priming line and starting blob consume a small amount of additional
  filament and build-plate space.
- The operator must be able to hear the buzzer and may need to attend the
  printer during priming.
- The cooler bed setting is specific to the farm's PETG process and should be
  revalidated if the material, printer, or environmental conditions change.
- The custom profile is specialized for this print farm and should not be
  assumed to be the correct default for unrelated materials or workflows.

## Alternatives Considered

### Factory profile

The factory profile remains suitable for general-purpose printing, but its
perimeter ring and lack of farm-specific notification and motor behavior make
it less suitable for this workflow.

### Priming without the initial blob

A plain priming line would use less filament, but it would not address the PETG
blobs and residue that commonly remain on the nozzle tip.

### Manual cleanup and motor control

Cleaning the nozzle and disabling the extruder motor manually would avoid
profile changes, but it increases operator effort and makes unattended or
repeated farm operation less consistent.
