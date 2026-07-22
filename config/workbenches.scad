//////////////////////////////////////////////////////////////////////
// LibFile: workbenches.scad
// Project: Dovetail Stack
// FileGroup: Workbench Routing
// FileSummary: Defines independent Frame, Plug, and Catalog workbenches.
//////////////////////////////////////////////////////////////////////

WORKBENCH_NAMES = ["development", "frame", "plug", "catalog"];

function workbench_name_valid(name) =
    len([for (candidate = WORKBENCH_NAMES)
        if (candidate == name) candidate]) == 1;

function workbench_render_mode_allowed(name, mode) =
    workbench_name_valid(name) && mode == "report_only";

module validate_workbench_selection(
    workbench_name,
    project_name,
    project_registry,
    render_mode
) {
    assert(workbench_name_valid(workbench_name),
        str("Unknown Dovetail Stack workbench: ", workbench_name));
    assert(len(records_named(project_registry, project_name)) == 1,
        str("Project '", project_name,
            "' is not registered in workbench '", workbench_name, "'."));
    assert(workbench_render_mode_allowed(workbench_name, render_mode),
        str("Render mode '", render_mode,
            "' is not allowed in workbench '", workbench_name, "'."));

    echo(str("DOVETAIL STACK WORKBENCH: ", workbench_name));
    echo("DOVETAIL STACK WORKBENCH VALIDATION: PASS");
}
