//////////////////////////////////////////////////////////////////////
// LibFile: main.scad
// Project: Dovetail Stack
// FileGroup: Shared Workbench Orchestrator
// FileSummary: Routes executable wrappers through the independent framework.
//////////////////////////////////////////////////////////////////////

include <dovetail_stack.scad>
include <config/defaults.scad>
include <config/workbenches.scad>
include <registries/frame_projects.scad>
include <registries/plug_projects.scad>
include <registries/catalog_projects.scad>
include <config/projects.scad>

module run_dovetail_stack_project() {
    validate_workbench_selection(
        workbench_name = wb_workbench_name,
        project_name = wb_project_name,
        project_registry = PROJECTS,
        render_mode = wb_render_mode
    );

    selected_project = named_record(
        PROJECTS,
        wb_project_name,
        "Dovetail Stack project"
    );

    validate_project(selected_project);
    report_project(selected_project, wb_report_level);
}

run_dovetail_stack_project();
