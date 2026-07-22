//////////////////////////////////////////////////////////////////////
// LibFile: public_foundation_contract.scad
// Project: Dovetail Stack
// FileGroup: Contract Test
// FileSummary: Verifies the independent data and lookup foundation.
//////////////////////////////////////////////////////////////////////

include <../dovetail_stack.scad>

TEST_PROJECTS = [
    project_spec(
        name = "TEST_FRAME",
        kind = "frame",
        status = "laboratory",
        notes = "Frame contract fixture."
    ),
    project_spec(
        name = "TEST_PLUG",
        kind = "plug",
        status = "laboratory",
        notes = "Plug contract fixture."
    )
];

frame_project = named_record(TEST_PROJECTS, "TEST_FRAME", "test project");
plug_project = named_record(TEST_PROJECTS, "TEST_PLUG", "test project");
validate_project(frame_project);
validate_project(plug_project);

assert(frame_project[PR_KIND] == "frame");
assert(plug_project[PR_KIND] == "plug");
assert(DOVETAIL_STACK_API_VERSION == 1);
assert(DOVETAIL_STACK_SCHEMA_VERSION == 1);
assert(DOVETAIL_STACK_SCAFFOLD_VERSION == 1);

echo("DOVETAIL STACK PUBLIC FOUNDATION CONTRACT: PASS");
