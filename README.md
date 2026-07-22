# Dovetail Stack

Dovetail Stack develops serpentine printed carriers and separate plug-in mating surfaces.

The frame supplies bulk, stiffness, alignment, and load distribution. Replaceable plugs supply the precise male, female, or alternative working surface.

## Current status

Batch 001 establishes the independent OpenSCAD framework only. No printable geometry is included yet.

## Workbenches

- `workbenches/frame.scad` — mutable frame and carrier-interface development.
- `workbenches/plug.scad` — mutable plug and working-interface development.
- `workbenches/catalog.scad` — read-only destination for accepted frame and plug objects.
- `default.scad` — broad maintainer entry point.

## Planned first geometry

1. Straight rectangular serpentine frame.
2. Two continuous carrier channels.
3. Replaceable male dovetail plug pair.
4. Replaceable female dovetail plug pair.
5. Assembly preview without merging the printable bodies.

## Independence

The repository copies proven framework patterns from Polygon Stack and Grid Stack, but it has no runtime dependency on either project. Every copied file is native to Dovetail Stack and may evolve independently.

## Development workflow

Discuss → implement → delta archive → user test → user commit → reconcile to commit SHA.
