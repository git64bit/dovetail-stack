//////////////////////////////////////////////////////////////////////
// LibFile: schema.scad
// Project: Dovetail Stack
// FileGroup: Data Model
// FileSummary: Constructor functions for Dovetail Stack records.
//////////////////////////////////////////////////////////////////////

function project_spec(
    name,
    kind,
    status = "stub",
    notes = ""
) = [name, kind, status, notes];
