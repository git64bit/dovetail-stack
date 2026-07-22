//////////////////////////////////////////////////////////////////////
// LibFile: plug_projects.scad
// Project: Dovetail Stack
// FileGroup: Plug Laboratory Registry
// FileSummary: Registers mutable plug and working-interface projects.
//////////////////////////////////////////////////////////////////////

PLUG_PROJECTS = [
    project_spec(
        name = "DOVETAIL_PLUG_LAB",
        kind = "plug",
        status = "laboratory",
        notes = str(
            "Mutable replaceable plug. Future geometry will separate the ",
            "carrier interface from the external male or female dovetail."
        )
    )
];
