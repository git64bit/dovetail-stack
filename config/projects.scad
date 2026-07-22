//////////////////////////////////////////////////////////////////////
// LibFile: projects.scad
// Project: Dovetail Stack
// FileGroup: Workbench Project Router
// FileSummary: Exposes only the registry selected by the active workbench.
//////////////////////////////////////////////////////////////////////

DEVELOPMENT_PROJECTS = concat(
    FRAME_PROJECTS,
    PLUG_PROJECTS,
    CATALOG_PROJECTS
);

PROJECTS =
    wb_workbench_name == "frame" ? FRAME_PROJECTS :
    wb_workbench_name == "plug" ? PLUG_PROJECTS :
    wb_workbench_name == "catalog" ? CATALOG_PROJECTS :
    DEVELOPMENT_PROJECTS;
