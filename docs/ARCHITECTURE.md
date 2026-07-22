# Architecture

Dovetail Stack follows the same high-level framework used by the prior Stack projects while remaining an independent codebase.

## Workbench separation

- **Frame Laboratory** creates mutable serpentine carriers and carrier channels.
- **Plug Laboratory** creates mutable male, female, and alternative working-surface plugs.
- **Catalog** renders accepted immutable objects read-only.

## Data separation

Frame and plug records remain separate even when an assembly preview displays them together. A frame and plug can therefore be printed with different materials, orientations, layer heights, and dimensional compensation.

## Geometry boundary

The project owns both the frame and plug geometry, but does not require them to share one printable body. The first target is a standardized carrier interface that can accept multiple working interfaces.

## Runtime independence

No `use` or `include` statement may reach into Grid Stack or Polygon Stack. Proven framework files are copied, renamed, and maintained locally.
