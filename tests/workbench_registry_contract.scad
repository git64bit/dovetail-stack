//////////////////////////////////////////////////////////////////////
// LibFile: workbench_registry_contract.scad
// Project: Dovetail Stack
// FileGroup: Contract Test
// FileSummary: Verifies Frame, Plug, and Catalog registry isolation.
//////////////////////////////////////////////////////////////////////

include <../dovetail_stack.scad>
include <../config/defaults.scad>
include <../config/workbenches.scad>
include <../registries/frame_projects.scad>
include <../registries/plug_projects.scad>
include <../registries/catalog_projects.scad>

assert(len(FRAME_PROJECTS) == 1);
assert(FRAME_PROJECTS[0][PR_NAME] == "SERPENTINE_FRAME_LAB");
assert(FRAME_PROJECTS[0][PR_KIND] == "frame");
assert(FRAME_PROJECTS[0][PR_STATUS] == "laboratory");

assert(len(PLUG_PROJECTS) == 1);
assert(PLUG_PROJECTS[0][PR_NAME] == "DOVETAIL_PLUG_LAB");
assert(PLUG_PROJECTS[0][PR_KIND] == "plug");
assert(PLUG_PROJECTS[0][PR_STATUS] == "laboratory");

assert(len(CATALOG_PROJECTS) == 1);
assert(CATALOG_PROJECTS[0][PR_NAME] == "CATALOG_WORKBENCH_STUB");

assert(len(records_named(FRAME_PROJECTS, "DOVETAIL_PLUG_LAB")) == 0);
assert(len(records_named(PLUG_PROJECTS, "SERPENTINE_FRAME_LAB")) == 0);
assert(len(records_named(CATALOG_PROJECTS, "SERPENTINE_FRAME_LAB")) == 0);
assert(len(records_named(CATALOG_PROJECTS, "DOVETAIL_PLUG_LAB")) == 0);

assert(workbench_render_mode_allowed("frame", "report_only"));
assert(workbench_render_mode_allowed("plug", "report_only"));
assert(workbench_render_mode_allowed("catalog", "report_only"));
assert(!workbench_render_mode_allowed("frame", "structural_frame"));
assert(DOVETAIL_STACK_SCAFFOLD_VERSION == 1);

echo("DOVETAIL STACK WORKBENCH REGISTRY CONTRACT: PASS");
