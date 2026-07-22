//////////////////////////////////////////////////////////////////////
// LibFile: validation.scad
// Project: Dovetail Stack
// FileGroup: Validation
// FileSummary: Validates shared project contracts.
//////////////////////////////////////////////////////////////////////

function dovetail_project_kind_valid(kind) =
    kind == "frame" ||
    kind == "plug" ||
    kind == "catalog";

function dovetail_project_status_valid(status) =
    status == "stub" ||
    status == "laboratory" ||
    status == "released" ||
    status == "retired";

module validate_project(project) {
    assert(len(project) == 4,
        "Dovetail Stack project records must contain four fields.");
    assert(is_string(project[PR_NAME]) && len(project[PR_NAME]) > 0,
        "Dovetail Stack project name must be a non-empty string.");
    assert(dovetail_project_kind_valid(project[PR_KIND]),
        str("Unknown Dovetail Stack project kind: ", project[PR_KIND]));
    assert(dovetail_project_status_valid(project[PR_STATUS]),
        str("Unknown Dovetail Stack project status: ", project[PR_STATUS]));
}
