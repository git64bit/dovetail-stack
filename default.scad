//////////////////////////////////////////////////////////////////////
// LibFile: default.scad
// Project: Dovetail Stack
// FileGroup: Development Workbench Entry Point
// FileSummary: Broad maintainer wrapper for architecture validation.
//////////////////////////////////////////////////////////////////////

/* [Project selection] */
project_name_selected = "SERPENTINE_FRAME_LAB"; // [SERPENTINE_FRAME_LAB,DOVETAIL_PLUG_LAB,CATALOG_WORKBENCH_STUB]

/* [Render mode] */
render_mode = "report_only"; // [report_only]

/* [Console report] */
report_level = "full"; // [summary,full]

/* [Hidden] */
workbench_name = "development";
include <main.scad>
