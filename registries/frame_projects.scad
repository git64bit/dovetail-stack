//////////////////////////////////////////////////////////////////////
// LibFile: frame_projects.scad
// Project: Dovetail Stack
// FileGroup: Frame Laboratory Registry
// FileSummary: Registers mutable serpentine carrier projects.
//////////////////////////////////////////////////////////////////////

FRAME_PROJECTS = [
    project_spec(
        name = "SERPENTINE_FRAME_LAB",
        kind = "frame",
        status = "laboratory",
        notes = str(
            "Mutable straight serpentine carrier. Future geometry will ",
            "provide standardized channels for replaceable plugs."
        )
    )
];
