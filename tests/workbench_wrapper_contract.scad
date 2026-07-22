//////////////////////////////////////////////////////////////////////
// LibFile: workbench_wrapper_contract.scad
// Project: Dovetail Stack
// FileGroup: Contract Test
// FileSummary: Verifies fallback values before geometry is introduced.
//////////////////////////////////////////////////////////////////////

include <../config/defaults.scad>

assert(wb_workbench_name == "development");
assert(wb_project_name == "SERPENTINE_FRAME_LAB");
assert(wb_render_mode == "report_only");
assert(wb_report_level == "full");

echo("DOVETAIL STACK WORKBENCH WRAPPER CONTRACT: PASS");
